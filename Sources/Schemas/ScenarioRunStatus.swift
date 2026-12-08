import Foundation

public enum ScenarioRunStatus: String, Codable, Hashable, CaseIterable, Sendable {
    /// The run has results still open.
    case running = "RUNNING"
    /// Every result is finished, or the deadline has passed.
    case completed = "COMPLETED"
    /// The run was cancelled before it completed. Its open results got an `ERROR` result.
    case cancelled = "CANCELLED"
}