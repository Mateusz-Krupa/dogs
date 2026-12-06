import Foundation
import Combine

/// Drives one set screen: the five reps, undo, the owner's explicit next-step
/// choice and abandonment. The verdict rules live in the domain; this only
/// moves data through the repositories and republishes the catalogue state.
///
/// Every action commits before it is acknowledged, and each one reports its
/// outcome instead of swallowing a failure (audit 3): the screen keeps showing
/// committed storage and offers the localized retry.
@MainActor
final class SetModel: ObservableObject {
    let entry: CatalogueEntry
    let dogId: String

    @Published private(set) var position: Position
    @Published private(set) var stored: StoredSet
    /// Why the step number jumped when the screen opened (F-1 explanation
    /// banner): set right after a choice moved across the environment axis.
    @Published var placeChange: PlaceChange?
    /// The owner's choice is committed, but the state that follows it could not
    /// be read. The screen then offers a reload of committed state — never a
    /// second choice and never controls tied to the finished set (task 3.4).
    @Published private(set) var needsStateReload = false

    enum PlaceChange: String { case harder, easier }

    /// What an owner action did to storage. `.failed` means nothing committed,
    /// so the same control is the explicit retry; `.committedNeeds*` means the
    /// mutation is durable and only its follow-up read is missing.
    enum ActionOutcome: Equatable {
        case committed
        case failed
        /// Committed choice with an unreadable follow-up: reload, do not replay.
        case committedNeedsReload
    }

    let model: AppModel
    private let progress: ProgressRepository
    private let sessions: SessionRepository

    init(entry: CatalogueEntry, position: Position, stored: StoredSet, dogId: String,
         model: AppModel, progress: ProgressRepository, sessions: SessionRepository) {
        self.entry = entry
        self.position = position
        self.stored = stored
        self.dogId = dogId
        self.model = model
        self.progress = progress
        self.sessions = sessions
    }

    // MARK: Derived (never stored) view of the set

    var reps: [RepOutcome] { stored.reps }
    var verdict: Verdict? { stored.verdict }
    var isComplete: Bool { stored.reps.count == TrainingRules.setSize }
    /// Fifth-rep undo stays available while the choice is pending (F-1).
    var canUndo: Bool {
        if stored.lifecycle == .active { return !stored.reps.isEmpty }
        return stored.awaitingChoice && !stored.reps.isEmpty
    }
    var awaitingChoice: Bool { stored.awaitingChoice }

    var currentStep: StepSeed {
        let index = min(max(position.stepOrdinal, 1), entry.steps.count) - 1
        return entry.steps[index]
    }

    var environment: EnvironmentSeed {
        model.content.environments.first { $0.id == position.environmentId }
            ?? model.content.environments[0]
    }

    var stepId: String {
        ContentSeeder.stepId(exerciseId: entry.id, ordinal: position.stepOrdinal)
    }

    var stage: DiagramStage {
        LureStages.stage(exerciseId: entry.id, stepOrdinal: position.stepOrdinal)
    }

    var motion: StepMotion {
        currentStep.motion ?? MotionByExercise.motion(forExerciseId: entry.id) ?? .up
    }

    var pose: Pose { currentStep.pose ?? entry.pose }

    // Availability of the easier/harder ends (JS: step bounds or an adjacent
    // environment rung).
    var canGoEasier: Bool {
        position.stepOrdinal > 1
            || (try? Progression.previousEnvironment(position.environmentId, ladder: model.ladder)) != nil
    }

    var canGoHarder: Bool {
        position.stepOrdinal < entry.steps.count
            || (try? Progression.nextEnvironment(position.environmentId, ladder: model.ladder)) != nil
    }

    /// The recommendation marking: push→harder, drop→easier, stick→same. It
    /// only decorates a button; every choice stays live.
    var suggestedDelta: Int {
        switch verdict {
        case .push: return 1
        case .drop: return -1
        case .stick, .none: return 0
        }
    }

    // MARK: Actions (each commits before returning)

    @discardableResult
    func record(_ outcome: RepOutcome) -> ActionOutcome {
        write(.repWrite) { try self.sessions.recordRep(outcome, sessionId: self.stored.sessionId) }
    }

    @discardableResult
    func undo() -> ActionOutcome {
        guard canUndo else { return .failed }
        return write(.undoWrite) { try self.sessions.undoLastRep(sessionId: self.stored.sessionId) }
    }

    /// Abandoning keeps the raw reps and earns no verdict. The screen dismisses
    /// only when this returns `.committed` (audit 2): a failed write must leave
    /// the active set exactly as it was, with the localized recovery visible.
    @discardableResult
    func abandon() -> ActionOutcome {
        write(.abandonWrite) { try self.sessions.abandon(sessionId: self.stored.sessionId) }
    }

    /// The owner's call. A failed transaction keeps the pending choice live; a
    /// committed choice whose follow-up read failed moves the screen into the
    /// reload state instead of offering stale controls or replaying the choice.
    func choose(_ delta: Int) -> ActionOutcome {
        let before = position
        let appliedChoice = progress.applyOwnerChoiceResult(
            sessionId: stored.sessionId, dogId: dogId, exerciseId: entry.id,
            delta: delta, stepCount: entry.steps.count,
            ladder: model.ladder, startingEnvironmentId: model.startingEnvironmentId)
        switch appliedChoice {
        case .failure:
            return .failed
        case .success(false):
            // The choice row already exists: it is committed. Replaying it is
            // not an option, so recover by reading committed state.
            return markNeedsReload()
        case .success(true):
            break
        }
        do {
            #if DEBUG
            try model.fireSessionFaultIfArmed(.choiceFollowUp)
            #endif
            let after = try progress.position(dogId: dogId, exerciseId: entry.id,
                                              startingEnvironmentId: model.startingEnvironmentId)
            position = after
            if after.environmentId != before.environmentId,
               let oldIndex = model.ladder.firstIndex(of: before.environmentId),
               let newIndex = model.ladder.firstIndex(of: after.environmentId) {
                placeChange = newIndex > oldIndex ? .harder : .easier
            }
            // Fresh set for the new position (F-1: materialised on open/first rep).
            stored = try sessions.resumableSet(dogId: dogId, exerciseId: entry.id,
                                               environmentId: after.environmentId, stepId: stepId)
        } catch {
            return markNeedsReload()
        }
        do {
            try model.recordChoiceApplied()
        } catch {
            // The choice and the position are committed; only the catalogue
            // re-publication is missing. Same recovery, never a replay.
            return markNeedsReload()
        }
        return .committed
    }

    /// Re-reads the committed position and its pending set after a follow-up
    /// failure. Applies nothing: it can only ever reveal what storage already
    /// holds, so the committed position shows once and never advances twice.
    @discardableResult
    func reloadState() -> ActionOutcome {
        do {
            #if DEBUG
            try model.fireSessionFaultIfArmed(.choiceFollowUp)
            #endif
            position = try progress.position(dogId: dogId, exerciseId: entry.id,
                                             startingEnvironmentId: model.startingEnvironmentId)
            stored = try sessions.resumableSet(dogId: dogId, exerciseId: entry.id,
                                               environmentId: position.environmentId, stepId: stepId)
            try model.recordChoiceApplied()
        } catch {
            return .failed
        }
        needsStateReload = false
        return .committed
    }

    // MARK: Storage helpers

    /// Runs one repository transaction and publishes it only after the commit.
    /// A failure — injected or genuine — leaves `stored` at the committed truth
    /// so the counter and the pips cannot drift ahead of the database.
    private func write(_ fault: SessionFault,
                       _ operation: () throws -> StoredSet) -> ActionOutcome {
        do {
            #if DEBUG
            try model.fireSessionFaultIfArmed(fault)
            #endif
            stored = try operation()
            return .committed
        } catch {
            return .failed
        }
    }

    private func markNeedsReload() -> ActionOutcome {
        needsStateReload = true
        return .committedNeedsReload
    }
}

private extension ProgressRepository {
    /// Wraps the throwing call so SetModel can keep one Result-based seam.
    func applyOwnerChoiceResult(sessionId: String, dogId: String, exerciseId: String,
                                delta: Int, stepCount: Int, ladder: [String],
                                startingEnvironmentId: String) -> Result<Bool, Error> {
        .init { try applyOwnerChoice(sessionId: sessionId, dogId: dogId, exerciseId: exerciseId,
                                     delta: delta, stepCount: stepCount, ladder: ladder,
                                     startingEnvironmentId: startingEnvironmentId) }
    }
}
