import Foundation

/// `Status` puts failures first when sorting descending, the default: `FAILED`, `ERROR`,
/// `TIMED_OUT`, `RUNNING`, `PENDING`, then `PASSED`. Ascending reverses that order.
public enum ScenarioResultSearchField: String, Codable, Hashable, CaseIterable, Sendable {
    case createdAt = "CreatedAt"
    case updatedAt = "UpdatedAt"
    case status = "Status"
}