import Foundation

/// Whether an organization's SCIM connection is on.
public enum ScimConnectionStatus: String, Codable, Hashable, CaseIterable, Sendable {
    /// The connection is on, and the identity provider can use its token.
    case active
    /// `delete` has started turning the connection off and has not finished. Its token no longer works, `create`
    /// and `rotateToken` answer 409, and `delete` carries it on.
    case turningOff = "decommissioning"
}