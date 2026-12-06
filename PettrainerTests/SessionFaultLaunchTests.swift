import XCTest
@testable import Pettrainer

/// Reviewer F-2: an environment-driven session fault is accepted only for an
/// explicitly isolated test database.
///
/// `SessionFaultLaunch` is pure, so every unsafe combination is checked here
/// without opening, creating or reading any database — in particular never the
/// owner's own store — and without mutating the real process environment. The
/// accepted path stays covered end-to-end by the `uitest-recover-*` fault cases
/// in `SessionRecoveryUITests`, and typed unit-test arming on synthetic fixtures
/// by `SessionRecoveryTests`.
final class SessionFaultLaunchTests: XCTestCase {
    /// Every value a `PETTRAINER_FAULT` launch may carry (the stable kebab-case
    /// raw values of `SessionFault`).
    private let knownFaults = ["position-read", "rep-write", "undo-write",
                               "abandon-write", "choice-follow-up"]

    /// Builds the launch environment in a local dictionary only.
    private func armed(fault: String?, name: String?, databaseURL: URL? = nil) -> SessionFault? {
        var environment: [String: String] = [:]
        if let fault { environment[SessionFaultLaunch.faultKey] = fault }
        if let name { environment[SessionFaultLaunch.databaseNameKey] = name }
        return SessionFaultLaunch.fault(databaseURLOverride: databaseURL, environment: environment)
    }

    // MARK: Accepted launch

    func testAKnownFaultWithAnIsolatedTestDatabaseNameArmsExactlyThatFault() {
        let name = "uitest-recover-selector-\(UUID().uuidString).sqlite"
        for raw in knownFaults {
            XCTAssertEqual(armed(fault: raw, name: name), SessionFault(rawValue: raw),
                           "\(raw) alongside a valid uitest name must arm its own fault")
        }
        XCTAssertTrue(SessionFaultLaunch.isTestDatabaseName(name))
    }

    // MARK: Rejected database selection

    func testAFaultIsIgnoredUnlessTheDatabaseNameIsAnIsolatedTestFile() {
        let unsafeNames: [String?] = [
            nil,        // nothing selected: the launch would hit the owner's file
            "",         // an empty selection is not a selection
            AppDatabase.fileName,   // the owner's own store, by its own constant
            "pettrainer.sqlite",    // …and spelled out
            "Pettrainer/AppDatabase/pettrainer.sqlite",
            "/tmp/uitest-x.sqlite",                 // absolute path
            "uitest-x.sqlite/../pettrainer.sqlite", // traversal hidden in the name
            "../pettrainer.sqlite",                 // traversal out of the folder
            "sub/uitest-x.sqlite",                  // forward separator
            "sub\\uitest-x.sqlite",                 // backslash separator
            "uitest-a b.sqlite",                    // whitespace inside the name
            " uitest-x.sqlite",                     // leading whitespace
            "uitest-x.sqlite\n",                    // trailing control character
            "uitest-.sqlite",                       // empty test-name stem
            "uitest-x.db",                          // right prefix, wrong suffix
            "uitest-x.sqlite.bak",                  // another extension hiding behind it
            "uitest-x.sqlite ",                     // trailing whitespace
            "recover-x.sqlite",                     // no `uitest-` prefix
            "UITEST-x.sqlite",                      // the prefix is not case-insensitive
        ]
        for name in unsafeNames {
            XCTAssertNil(armed(fault: "rep-write", name: name),
                         "an environment fault armed against \(name ?? "<no selection>")")
        }
    }

    // MARK: Rejected fault values

    func testAnUnknownOrEmptyFaultValueIsNeverArmed() {
        let name = "uitest-recover-selector-\(UUID().uuidString).sqlite"
        let unsafeFaults: [String?] = [
            nil, "", "  ", "rep_write", "REP-WRITE", "position reads",
            "position-read ", "choice-follow", "pettrainer-fault", "0",
        ]
        for fault in unsafeFaults {
            XCTAssertNil(armed(fault: fault, name: name),
                         "an unknown launch value armed a fault: \(fault ?? "<missing>")")
        }
    }

    // MARK: Constructor override

    func testADatabaseChosenInCodeNeverConsumesTheEnvironmentFault() {
        // A value only. The selector must not touch it, and neither may this test:
        // the directory is deliberately never created.
        let fixture = FileManager.default.temporaryDirectory
            .appendingPathComponent("pettrainer-selector-\(UUID().uuidString)")
            .appendingPathComponent("fixture.sqlite")
        let name = "uitest-recover-selector-\(UUID().uuidString).sqlite"
        for raw in knownFaults {
            XCTAssertNil(armed(fault: raw, name: name, databaseURL: fixture),
                         "the code-selected store supersedes the environment name")
        }
        XCTAssertFalse(FileManager.default.fileExists(atPath: fixture.path),
                       "validating the launch configuration created a database")
    }
}
