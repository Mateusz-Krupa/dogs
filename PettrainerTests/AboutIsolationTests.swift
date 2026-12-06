import SwiftUI
import XCTest
@testable import Pettrainer

/// Audit 1: the About surface and the public destinations behind it.
///
/// Two things are proven here. First, the shipped configuration is exactly the
/// owner-approved disclosure — real HTTPS destinations, no placeholders, the
/// publisher name, and language-correct anchors matching `site/index.html`.
/// Second, reading About is write-free in the `PuppyIsolationTests` sense: the
/// real body is rendered against a synthetic scored database and the raw rows
/// must be identical afterwards, so opening privacy information can never
/// initialize a set, a position or a rep.
@MainActor
final class AboutIsolationTests: XCTestCase {
    private var directory: URL!
    private var url: URL!

    override func setUpWithError() throws {
        directory = FileManager.default.temporaryDirectory
            .appendingPathComponent("pettrainer-about-iso-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        url = directory.appendingPathComponent("about.sqlite")
    }

    override func tearDown() {
        try? FileManager.default.removeItem(at: directory)
        super.tearDown()
    }

    /// A dog with real scored state: one partial set, one completed set whose
    /// choice was applied (position, mastery, context rows) and one untouched
    /// exercise. About must leave every one of those bytes alone.
    private func seedScoredState() throws -> AppModel {
        let model = AppModel(bundle: .main, databaseURL: url)
        XCTAssertEqual(model.state, .ready)
        let content = model.content
        let db = try AppDatabase.open(url: url, content: content)
        let progress = ProgressRepository(db: db)
        let sessions = SessionRepository(db: db, progress: progress)
        let dogId = model.dogId

        var sit = try sessions.resumableSet(dogId: dogId, exerciseId: "sit",
                                            environmentId: "quiet-room",
                                            stepId: ContentSeeder.stepId(exerciseId: "sit", ordinal: 1))
        _ = try sessions.recordRep(.hit, sessionId: sit.sessionId)
        sit = try sessions.recordRep(.miss, sessionId: sit.sessionId)

        var look = try sessions.resumableSet(dogId: dogId, exerciseId: "look",
                                             environmentId: "quiet-room",
                                             stepId: ContentSeeder.stepId(exerciseId: "look", ordinal: 1))
        for _ in 0..<TrainingRules.setSize {
            look = try sessions.recordRep(.hit, sessionId: look.sessionId)
        }
        let applied = try progress.applyOwnerChoice(
            sessionId: look.sessionId, dogId: dogId, exerciseId: "look", delta: 1,
            stepCount: content.exercise(id: "look")?.steps.count ?? 1,
            ladder: content.environmentLadder, startingEnvironmentId: "quiet-room")
        XCTAssertTrue(applied, "fixture choice was unexpectedly rejected")

        try NoseworkRepository(db: db).recordLevelCompletion(dogId: dogId, activityId: "cups",
                                                            levelOrdinal: 2)
        _ = try model.reload()
        XCTAssertNil(model.positions["wait"], "`wait` stays never-opened")
        XCTAssertEqual(model.positions["look"]?.stepOrdinal, 2, "the fixture advanced `look`")
        return model
    }

    private func rawDump() throws -> [String: [String]] {
        let db = try AppDatabase.open(url: url, content: ContentLoader.load(bundle: .main))
        var out: [String: [String]] = [:]
        for table in ["dog", "session", "rep", "session_choice", "position",
                      "context_progress", "mastery", "nosework_progress"] {
            let rows = try db.query("SELECT * FROM \(table) ORDER BY rowid")
            out[table] = rows.map { row in
                row.keys.sorted().map { key in
                    switch row[key] {
                    case .text(let text)?: "\(key)=\(text)"
                    case .integer(let number)?: "\(key)=\(number)"
                    case .real(let double)?: "\(key)=\(double)"
                    case .null?: "\(key)=<null>"
                    case .none: "\(key)=<absent>"
                    }
                }.joined(separator: "|")
            }
        }
        return out
    }

    /// Forces SwiftUI to evaluate the real body — the same read the owner gets.
    private func renderAbout(in model: AppModel, locale: String) {
        let renderer = ImageRenderer(content:
            AboutView()
                .environment(\.locale, Locale(identifier: locale))
                .frame(width: 390, height: 780)
        )
        renderer.scale = 2
        XCTAssertNotNil(renderer.cgImage, "About failed to render in \(locale)")
    }

    // MARK: Configuration

    func testApprovedPublicDestinationsAreRealAndComplete() {
        let config = PublicConfig.approved
        XCTAssertEqual(config.publisher, "ChattyTech Solutions - Mateusz Krupa")
        XCTAssertEqual(config.supportEmail, "info@chatty-pal.com")
        XCTAssertEqual(config.siteURL.absoluteString, "https://pettrainer.chatty-pal.com/")
        XCTAssertEqual(config.mailToURL.absoluteString, "mailto:info@chatty-pal.com")
        for url in [config.siteURL, config.privacyPlURL, config.privacyEnURL, config.supportURL] {
            XCTAssertEqual(url.scheme, "https", "\(url) must be HTTPS")
            XCTAssertEqual(url.host, "pettrainer.chatty-pal.com", "\(url) is not the canonical host")
        }
    }

    func testNativeLinksPointAtTheSameAnchorsThePageShips() throws {
        // The anchors are the contract between `site/index.html` and the app.
        XCTAssertEqual(configAnchor(config.privacyPlURL), "privacy-pl")
        XCTAssertEqual(configAnchor(config.privacyEnURL), "privacy-en")
        XCTAssertEqual(configAnchor(config.supportURL), "support")

        // No placeholder may survive into a release build.
        let banned = ["REPLACE", "example.", "placeholder", "TODO", "localhost", ".local"]
        for url in [config.siteURL, config.privacyPlURL, config.privacyEnURL, config.supportURL,
                    config.mailToURL] {
            let value = url.absoluteString.lowercased()
            for needle in banned {
                XCTAssertFalse(value.contains(needle.lowercased()),
                               "placeholder fragment \(needle) in \(url)")
            }
        }
    }

    func testPrivacyLinkFollowsTheReadingLanguage() {
        let config = PublicConfig.approved
        XCTAssertEqual(config.privacyURL(locale: "en").fragment, "privacy-en")
        XCTAssertEqual(config.privacyURL(locale: "pl").fragment, "privacy-pl")
        // Anything unsupported resolves to Polish, the shipped default — the
        // same rule `ContentLocale.resolve` applies to content.
        XCTAssertEqual(config.privacyURL(locale: "de").fragment, "privacy-pl")
    }

    private var config: PublicConfig { PublicConfig.approved }

    private func configAnchor(_ url: URL) -> String? { url.fragment }

    // MARK: About is write-free

    func testReadingAboutWritesNothingInEitherLanguage() throws {
        let model = try seedScoredState()
        let before = try rawDump()
        XCTAssertFalse(before["session"]!.isEmpty, "fixture must hold scored rows")
        XCTAssertFalse(before["rep"]!.isEmpty, "fixture must hold raw reps")

        renderAbout(in: model, locale: "pl")
        renderAbout(in: model, locale: "en")
        try model.reload()

        XCTAssertEqual(try rawDump(), before, "reading About moved scored storage")
        XCTAssertNil(model.positions["wait"], "reading About initialized an exercise")
    }

    func testAboutStaysUsefulWhenStorageNeverOpened() throws {
        // The route exists without repositories, so the recovery shell can
        // still reach contact information. A missing parent folder is the same
        // real boot failure the storage-recovery screen shows.
        let blocked = AppModel(bundle: .main,
                               databaseURL: directory.appendingPathComponent("missing/x.sqlite"))
        if case .ready = blocked.state {
            return XCTFail("the fixture was meant to fail storage")
        }
        renderAbout(in: blocked, locale: "pl")
        // Contact information is configuration, not training data.
        XCTAssertEqual(PublicConfig.approved.supportEmail, "info@chatty-pal.com")
    }

    // MARK: The disclosure matches what the code actually does

    func testPrivacyManifestStaysConsistentWithTheDisclosedBehaviour() throws {
        // About promises: no tracking, no advertising SDK, no data collected.
        // The shipped manifest must keep saying so — it is not the policy
        // itself, but a contradiction between the two would be a disclosure bug.
        let url = try XCTUnwrap(Bundle.main.url(forResource: "PrivacyInfo",
                                                withExtension: "xcprivacy"))
        let data = try Data(contentsOf: url)
        let plist = try XCTUnwrap(PropertyListSerialization.propertyList(
            from: data, format: nil) as? [String: Any])
        let tracking = plist["NSPrivacyTracking"] as? Bool
        XCTAssertEqual(tracking, false, "About claims no tracking; the manifest must agree")
        // Absent or empty both mean the same promise: no tracking domains.
        XCTAssertTrue((plist["NSPrivacyTrackingDomains"] as? [Any] ?? []).isEmpty,
                      "About claims no tracking domains")
        XCTAssertTrue((plist["NSPrivacyCollectedDataTypes"] as? [Any] ?? []).isEmpty,
                      "About claims the app uploads no data")
    }
}
