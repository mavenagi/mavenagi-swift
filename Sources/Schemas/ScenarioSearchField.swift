import Foundation

public enum ScenarioSearchField: String, Codable, Hashable, CaseIterable, Sendable {
    case createdAt = "CreatedAt"
    case updatedAt = "UpdatedAt"
    case name = "Name"
}