import Foundation

/// Named, one-shot storage failures used to drive the session recovery branches
/// deterministically (audits 2–3, reviewer R-1).
///
/// The seam is deliberately narrow: one value per real failure site, consulted
/// only where that specific read or write is about to happen, and cleared when
/// it fires so the owner's explicit retry reaches the genuine storage. There is
/// no interception layer and no repository protocol — the repositories stay the
/// authoritative implementations.
enum SessionFault: String {
    /// Kebab-case raw values: they are also the `PETTRAINER_FAULT` launch
    /// values an XCUITest passes, so they must be stable strings, not the
    /// Swift case names.
    /// The persisted-position read. Firing it must propagate *before* any
    /// resumable-set lookup or creation (R-1).
    case positionRead = "position-read"
    /// The rep-append transaction.
    case repWrite = "rep-write"
    /// The last-rep removal transaction.
    case undoWrite = "undo-write"
    /// The abandonment transaction.
    case abandonWrite = "abandon-write"
    /// The follow-up after a committed owner choice: reading the resulting
    /// position or opening its active set. The choice itself stays committed.
    case choiceFollowUp = "choice-follow-up"
}

/// The error a fired fault carries. Nothing renders it: the screens show the
/// localized recovery copy, exactly as they do for a real storage failure.
struct InjectedSessionFault: Error, Equatable {
    let fault: SessionFault
}

#if DEBUG
/// Whether a Debug launch may arm an in-process storage fault (final review F-2).
///
/// Pure by construction: it takes the values it judges, opens nothing and never
/// reads `ProcessInfo` itself, so the risky combinations — a fault with no
/// isolated database, a path, a traversal, or the owner's own store — are
/// testable without touching any database. The rule is a whitelist: only an
/// unmistakable `uitest-*.sqlite` basename authorizes an environment fault.
/// Debug-only, like every other fault seam, so no release build carries the
/// launch keys or a path from the environment into storage writes.
enum SessionFaultLaunch {
    /// Launch-environment keys. `PETTRAINER_DB_NAME` is the one `AppDatabase`
    /// already uses to pick the file inside its own directory.
    static let faultKey = "PETTRAINER_FAULT"
    static let databaseNameKey = "PETTRAINER_DB_NAME"

    /// Test databases live in the same folder as the owner's progress file and
    /// differ only by name, so an environment-supplied fault requires a name
    /// that cannot be anything else: `uitest-<something>.sqlite`.
    static let testNamePrefix = "uitest-"
    static let testNameSuffix = ".sqlite"
    /// Plain filename characters only: no separator, no backslash, no
    /// whitespace, no control character can slip through, so neither can a path
    /// or a traversal.
    private static let allowedNameCharacters =
        CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-")

    /// The one-shot fault this launch arms, or nil when it must arm nothing.
    ///
    /// - Parameter databaseURLOverride: the `AppModel` initializer's test hook.
    ///   When a database was chosen in code it is the effective store, so the
    ///   environment's name selects nothing and cannot authorize a fault; unit
    ///   tests arm faults through `armSessionFaultForTests` instead.
    static func fault(databaseURLOverride: URL?,
                      environment: [String: String]) -> SessionFault? {
        guard databaseURLOverride == nil,
              let raw = environment[faultKey], !raw.isEmpty,
              let fault = SessionFault(rawValue: raw),
              isTestDatabaseName(environment[databaseNameKey]) else { return nil }
        return fault
    }

    /// True only for an explicit, self-contained test database basename: the
    /// `uitest-` prefix, one plain name with no extra dot (so no `.`/`..` and no
    /// hidden extension), and the `.sqlite` suffix.
    static func isTestDatabaseName(_ name: String?) -> Bool {
        guard let name, !name.isEmpty, name != AppDatabase.fileName,
              name.hasPrefix(testNamePrefix), name.hasSuffix(testNameSuffix) else { return false }
        let stem = name.dropFirst(testNamePrefix.count).dropLast(testNameSuffix.count)
        guard !stem.isEmpty, !stem.contains(".") else { return false }
        return stem.unicodeScalars.allSatisfy(allowedNameCharacters.contains)
    }
}
#endif

/// Why the set screen cannot open. Every case is recoverable by retry or back —
/// `SetView` renders them identically because the owner's action is the same.
enum SessionFactoryError: Error, Equatable {
    /// Training storage is not open (the boot failure the root shell also
    /// reports); nothing was read, so nothing may be written from here.
    case storageUnavailable
    /// The exercise id is not in the shipped content any more.
    case exerciseUnavailable(String)
}
