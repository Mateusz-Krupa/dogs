import XCTest
@testable import Pettrainer

final class ZurichGoalsContentTests: XCTestCase {
    private let source = "zurich/practice-goals.json"

    private func bundledValue() throws -> JSONValue {
        let resource = CatalogueManifest.zurichGoals
        let url = try XCTUnwrap(Bundle.main.url(forResource: resource.resourceName,
                                                 withExtension: "json", subdirectory: "Content")
                                ?? Bundle.main.url(forResource: resource.resourceName,
                                                   withExtension: "json"))
        return try JSONValue(data: Data(contentsOf: url))
    }

    private func parse(_ value: JSONValue) throws -> ZurichGoalSet {
        try ZurichGoalsValidator.parse(value, source: source,
            knownExerciseIds: Set(ContentLoader.load(bundle: .main).catalogue.map(\.id)))
    }

    func testSixteenGoalCodesMapOnlyToExistingOrdinaryExercises() throws {
        let content = try ContentLoader.load(bundle: .main)
        let set = try XCTUnwrap(content.zurichGoals)
        XCTAssertEqual(set.goals.map(\.code), ZurichGoalsValidator.codes)
        XCTAssertEqual(set.goals.count, 16)
        XCTAssertEqual(set.sourceURL.absoluteString, ZurichGoalsValidator.sourceURL)
        XCTAssertEqual(set.publishedOn, "2024-11-25")
        XCTAssertTrue(set.goals[2].exerciseIds.isEmpty,
                      "reinforcer choice is not a dedicated exercise")
        for goal in set.goals {
            for id in goal.exerciseIds {
                XCTAssertNotNil(content.exercise(id: id), "\(goal.code) points at missing \(id)")
            }
        }
        let marked = Set(set.goals.flatMap(\.exerciseIds))
        XCTAssertTrue(marked.contains("play-end"))
        XCTAssertTrue(marked.contains("stay-60"))
        XCTAssertTrue(marked.contains("muzzle-10s"))
        XCTAssertTrue(marked.contains("pass-moving-group"))
    }

    func testValidatorRejectsUnknownExercisePassStateAndOutOfOrderCodes() throws {
        guard case .object(var root) = try bundledValue(),
              case .array(var goals) = try XCTUnwrap(root["goals"]),
              case .object(var first) = goals[0] else {
            return XCTFail("bundled mapping tree has the wrong shape")
        }
        first["exerciseIds"] = .array([.string("not-in-catalogue")])
        goals[0] = .object(first); root["goals"] = .array(goals)
        XCTAssertThrowsError(try parse(.object(root))) {
            XCTAssertTrue(String(describing: $0).contains("goals[0].exerciseIds[0]"))
        }

        guard case .object(var validRoot) = try bundledValue(),
              case .array(var validGoals) = try XCTUnwrap(validRoot["goals"]),
              case .object(var legalRow) = validGoals[0] else { return XCTFail("bad goal tree") }
        legalRow["passed"] = .boolean(true)
        validGoals[0] = .object(legalRow); validRoot["goals"] = .array(validGoals)
        XCTAssertThrowsError(try parse(.object(validRoot))) {
            XCTAssertTrue(String(describing: $0).contains("goals[0].passed"))
        }

        guard case .object(var orderedRoot) = try bundledValue(),
              case .array(var orderedGoals) = try XCTUnwrap(orderedRoot["goals"]),
              case .object(var wrongCode) = orderedGoals[0] else { return XCTFail("bad goal tree") }
        wrongCode["code"] = .string("3.2.1")
        orderedGoals[0] = .object(wrongCode); orderedRoot["goals"] = .array(orderedGoals)
        XCTAssertThrowsError(try parse(.object(orderedRoot))) {
            XCTAssertTrue(String(describing: $0).contains("goals[0].code"))
        }
    }

    func testExerciseMarkerIsLocalizedAndPreparationNotCertification() {
        XCTAssertEqual(StringsTable.string("zurich.exerciseMarker", language: "pl"),
                       "Cel kursu: przygotowanie")
        XCTAssertEqual(StringsTable.string("zurich.exerciseMarker", language: "en"),
                       "Course-goal practice")
        XCTAssertEqual(StringsTable.string("zurich.exerciseMarkerAccessibility", language: "pl"),
                       "Ćwiczenie przygotowujące do wymaganego celu kursu w Zurychu")
        XCTAssertEqual(StringsTable.string("zurich.exerciseMarkerAccessibility", language: "en"),
                       "Practice for a required Zurich course goal")
    }
}
