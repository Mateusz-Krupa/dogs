import Foundation

struct ZurichGoal {
    /// Stable identifier from the canton objective document, e.g. `4.2.1c`.
    let code: String
    /// Existing exercise rows that prepare for this goal; never proof of a pass.
    let exerciseIds: [String]
}

struct ZurichGoalSet {
    let sourceURL: URL
    let publishedOn: String
    let goals: [ZurichGoal]
}
