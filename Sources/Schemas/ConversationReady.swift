import Foundation

/// Conversation created successfully. The client may start sending audio.
public struct ConversationReady: Codable, Hashable, Sendable {
    /// When the server sent the event.
    public let timestamp: Date
    public let type: ConversationReady
    /// The ID of the conversation this call belongs to. On a `connectVoice` call, it is the conversation you passed to `connectVoice`.
    public let conversationId: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        timestamp: Date,
        type: ConversationReady,
        conversationId: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.timestamp = timestamp
        self.type = type
        self.conversationId = conversationId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.timestamp = try container.decode(Date.self, forKey: .timestamp)
        self.type = try container.decode(ConversationReady.self, forKey: .type)
        self.conversationId = try container.decode(String.self, forKey: .conversationId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.timestamp, forKey: .timestamp)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.conversationId, forKey: .conversationId)
    }

    public enum ConversationReady: String, Codable, Hashable, CaseIterable, Sendable {
        case conversationReady = "conversation_ready"
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case timestamp
        case type
        case conversationId
    }
}