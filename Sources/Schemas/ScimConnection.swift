import Foundation

/// An organization's SCIM connection and its token's dates. The token itself is returned only by `create` and
/// `rotateToken`. Shown in Agent Designer as "SCIM connection details", with the token as "Auth token".
public struct ScimConnection: Codable, Hashable, Sendable {
    /// Whether the connection is on, or still being turned off.
    public let status: ScimConnectionStatus
    /// When the connection was set up.
    public let createdAt: Date
    /// When the current token was issued. Absent once it has expired or been revoked, until `rotateToken`, and
    /// while the connection is `TURNING_OFF`.
    public let tokenCreatedAt: Date?
    /// When the current token stops working. Absent once it has expired or been revoked, until `rotateToken`, and
    /// while the connection is `TURNING_OFF`.
    public let tokenExpiresAt: Date?
    /// When the identity provider last used the current token, to within a few minutes. Absent before its first
    /// use, and whenever the token dates are.
    public let tokenLastUsedAt: Date?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        status: ScimConnectionStatus,
        createdAt: Date,
        tokenCreatedAt: Date? = nil,
        tokenExpiresAt: Date? = nil,
        tokenLastUsedAt: Date? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.status = status
        self.createdAt = createdAt
        self.tokenCreatedAt = tokenCreatedAt
        self.tokenExpiresAt = tokenExpiresAt
        self.tokenLastUsedAt = tokenLastUsedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decode(ScimConnectionStatus.self, forKey: .status)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.tokenCreatedAt = try container.decodeIfPresent(Date.self, forKey: .tokenCreatedAt)
        self.tokenExpiresAt = try container.decodeIfPresent(Date.self, forKey: .tokenExpiresAt)
        self.tokenLastUsedAt = try container.decodeIfPresent(Date.self, forKey: .tokenLastUsedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encodeIfPresent(self.tokenCreatedAt, forKey: .tokenCreatedAt)
        try container.encodeIfPresent(self.tokenExpiresAt, forKey: .tokenExpiresAt)
        try container.encodeIfPresent(self.tokenLastUsedAt, forKey: .tokenLastUsedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case status
        case createdAt
        case tokenCreatedAt
        case tokenExpiresAt
        case tokenLastUsedAt
    }
}