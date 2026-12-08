import Foundation

/// Where an organization is in its lifecycle. A deleted organization is never returned.
public enum OrganizationStatus: String, Codable, Hashable, CaseIterable, Sendable {
    /// The organization is in use.
    case active = "ACTIVE"
    /// The organization is archived: marked as no longer in use. It and its agents still work as in an `ACTIVE` organization, and they can be read and edited. Archived organizations that stay unused may be deleted automatically in the future, with their agents.
    case inactive = "INACTIVE"
}