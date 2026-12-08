import Foundation

public enum ScenarioSuiteSearchField: String, Codable, Hashable, CaseIterable, Sendable {
    case createdAt = "CreatedAt"
    case updatedAt = "UpdatedAt"
    case name = "Name"
}