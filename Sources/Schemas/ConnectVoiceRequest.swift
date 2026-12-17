import Foundation

public struct ConnectVoiceRequest: Codable, Hashable, Sendable {
    /// The protocol the client uses to carry the call's audio.
    public let `protocol`: VoiceProtocol
    /// The user who is calling, as `ask` takes it: a user of the calling app, or with a person's own
    /// token, the person. Maven attributes the caller's turns to this user.
    public let userId: EntityIdBase
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        protocol: VoiceProtocol,
        userId: EntityIdBase,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.protocol = `protocol`
        self.userId = userId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.protocol = try container.decode(VoiceProtocol.self, forKey: .protocol)
        self.userId = try container.decode(EntityIdBase.self, forKey: .userId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.protocol, forKey: .protocol)
        try container.encode(self.userId, forKey: .userId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case `protocol`
        case userId
    }
}