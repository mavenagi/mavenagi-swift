import Foundation

/// The fields an agent variant search can be ordered by.
public enum AgentVariantSortField: String, Codable, Hashable, CaseIterable, Sendable {
    case createdAt = "CreatedAt"
    case updatedAt = "UpdatedAt"
}