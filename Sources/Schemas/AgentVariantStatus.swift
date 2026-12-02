import Foundation

/// Represents the status of an agent variant.
public enum AgentVariantStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case active = "ACTIVE"
    /// Shown in Agent Designer as "Archived".
    case inactive = "INACTIVE"
    case deleted = "DELETED"
}