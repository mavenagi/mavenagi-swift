import Foundation

/// A member's role in the organization. Deprecated: org roles will be replaced by scopes granted on the
/// organization, which this API does not offer yet. Keep using this until then.
public enum MemberRole: String, Codable, Hashable, CaseIterable, Sendable {
    case owner = "OWNER"
    case admin = "ADMIN"
    case reader = "READER"
}