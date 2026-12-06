import Foundation

/// The sixteen selected dog-side goals from the official practical curriculum.
/// This is not a validator for course completion, dog eligibility or teaching methods.
enum ZurichGoalsValidator {
    static let sourceURL = "https://www.zh.ch/content/dam/zhweb/bilder-dokumente/themen/umwelt-tiere/tiere/veterinaeramt/hunde/rev--huv-2025/lernziele_praktische_hundeausbildung250321.pdf"
    static let codes = [
        "1.1.1", "1.3.1", "3.1.1", "3.2.1", "3.2.2", "3.2.3", "3.2.4", "3.2.5",
        "3.2.6", "3.3.1", "4.2.1a", "4.2.1b", "4.2.1c", "4.2.1d", "4.2.1e", "5.1.1",
    ]

    static func parse(_ value: JSONValue, source: String,
                      knownExerciseIds: Set<String>) throws -> ZurichGoalSet {
        let root = try Checks.expectRecord(value, source: source, path: "")
        try onlyKeys(root, ["source", "goals"], source: source, path: "")
        let citation = try Checks.expectRecord(root["source"], source: source, path: "source")
        try onlyKeys(citation, ["url", "publishedOn"], source: source, path: "source")
        let urlText = try Checks.expectString(citation["url"], source: source, path: "source.url")
        guard urlText == sourceURL, let url = URL(string: urlText) else {
            throw Checks.contentError(source: source, path: "source.url",
                                      "must name the reviewed canton objective document")
        }
        let publishedOn = try Checks.expectString(citation["publishedOn"],
                                                   source: source, path: "source.publishedOn")
        guard publishedOn == "2024-11-25" else {
            throw Checks.contentError(source: source, path: "source.publishedOn",
                                      "must match the reviewed document version")
        }
        guard let rawGoals = root["goals"]?.arrayValue, rawGoals.count == codes.count else {
            throw Checks.contentError(source: source, path: "goals",
                                      "must contain the sixteen selected dog goals")
        }
        let goals = try rawGoals.enumerated().map { index, item -> ZurichGoal in
            let path = Checks.fieldPath("goals", index)
            let record = try Checks.expectRecord(item, source: source, path: path)
            try onlyKeys(record, ["code", "exerciseIds"], source: source, path: path)
            let code = try Checks.expectString(record["code"], source: source,
                                               path: Checks.fieldPath(path, "code"))
            guard code == codes[index] else {
                throw Checks.contentError(source: source, path: Checks.fieldPath(path, "code"),
                                          "must be \(codes[index]) in official order")
            }
            let linkPath = Checks.fieldPath(path, "exerciseIds")
            let exerciseIds = try Checks.expectStringList(record["exerciseIds"],
                                                          source: source, path: linkPath)
            guard Set(exerciseIds).count == exerciseIds.count else {
                throw Checks.contentError(source: source, path: linkPath,
                                          "must not repeat an exercise link")
            }
            for (linkIndex, exerciseId) in exerciseIds.enumerated() {
                guard knownExerciseIds.contains(exerciseId) else {
                    throw Checks.contentError(source: source,
                                              path: Checks.fieldPath(linkPath, linkIndex),
                                              "must reference a bundled exercise")
                }
            }
            return ZurichGoal(code: code, exerciseIds: exerciseIds)
        }
        return ZurichGoalSet(sourceURL: url, publishedOn: publishedOn, goals: goals)
    }

    private static func onlyKeys(_ fields: [String: JSONValue], _ allowed: Set<String>,
                                 source: String, path: String) throws {
        for key in fields.keys where !allowed.contains(key) {
            throw Checks.contentError(source: source, path: Checks.fieldPath(path, key),
                                      "is not part of the educational goal schema")
        }
    }
}
