import Foundation

/// What to give the identity provider. The token is shown only here.
public struct ScimProvisioningCredentials: Codable, Hashable, Sendable {
    /// The SCIM 2.0 base URL.
    public let endpoint: String
    /// The bearer token the identity provider sends with every SCIM request.
    public let token: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        endpoint: String,
        token: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.endpoint = endpoint
        self.token = token
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.endpoint = try container.decode(String.self, forKey: .endpoint)
        self.token = try container.decode(String.self, forKey: .token)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.endpoint, forKey: .endpoint)
        try container.encode(self.token, forKey: .token)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case endpoint
        case token
    }
}