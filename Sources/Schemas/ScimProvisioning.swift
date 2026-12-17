import Foundation

/// The organization's SCIM provisioning.
public struct ScimProvisioning: Codable, Hashable, Sendable {
    /// The SCIM 2.0 base URL to give the identity provider.
    public let endpoint: String
    /// The organization's SCIM connection. Absent while SCIM provisioning is not set up.
    public let connection: ScimConnection?
    /// Which directory groups give which role.
    public let groupRoles: [ScimGroupRole]
    /// The email domains the organization's SSO has verified. The directory can add only people whose email is in
    /// one of them, and `create` answers 409 while there are none.
    public let verifiedDomains: [String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        endpoint: String,
        connection: ScimConnection? = nil,
        groupRoles: [ScimGroupRole],
        verifiedDomains: [String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.endpoint = endpoint
        self.connection = connection
        self.groupRoles = groupRoles
        self.verifiedDomains = verifiedDomains
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.endpoint = try container.decode(String.self, forKey: .endpoint)
        self.connection = try container.decodeIfPresent(ScimConnection.self, forKey: .connection)
        self.groupRoles = try container.decode([ScimGroupRole].self, forKey: .groupRoles)
        self.verifiedDomains = try container.decode([String].self, forKey: .verifiedDomains)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.endpoint, forKey: .endpoint)
        try container.encodeIfPresent(self.connection, forKey: .connection)
        try container.encode(self.groupRoles, forKey: .groupRoles)
        try container.encode(self.verifiedDomains, forKey: .verifiedDomains)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case endpoint
        case connection
        case groupRoles
        case verifiedDomains
    }
}