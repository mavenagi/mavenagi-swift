import Foundation

public struct ConnectVoiceResponse: Codable, Hashable, Sendable {
    /// The credential for one call. Send it as `protocol` requires.
    public let token: String
    /// Where the client connects. Its form depends on `protocol`.
    public let connectUrl: String
    /// The deadline to connect. A call that is already connected keeps going after it.
    public let expiresAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        token: String,
        connectUrl: String,
        expiresAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.token = token
        self.connectUrl = connectUrl
        self.expiresAt = expiresAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.token = try container.decode(String.self, forKey: .token)
        self.connectUrl = try container.decode(String.self, forKey: .connectUrl)
        self.expiresAt = try container.decode(Date.self, forKey: .expiresAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.token, forKey: .token)
        try container.encode(self.connectUrl, forKey: .connectUrl)
        try container.encode(self.expiresAt, forKey: .expiresAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case token
        case connectUrl
        case expiresAt
    }
}