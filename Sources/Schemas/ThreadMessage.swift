import Foundation

/// A message that another person sent in the thread where the question was asked.
public struct ThreadMessage: Codable, Hashable, Sendable {
    /// The ID of the message in your system. Magi skips a message with the same ID as the question.
    public let conversationMessageId: EntityIdBase
    /// The ID of the person who sent the message, in your system. Magi reads this ID with the message.
    /// The ID never links that person to the thread.
    public let userId: EntityIdBase
    /// The name of the person who sent the message, as Magi reads it.
    public let userDisplayName: String?
    /// The text of the message.
    public let text: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        conversationMessageId: EntityIdBase,
        userId: EntityIdBase,
        userDisplayName: String? = nil,
        text: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.conversationMessageId = conversationMessageId
        self.userId = userId
        self.userDisplayName = userDisplayName
        self.text = text
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.conversationMessageId = try container.decode(EntityIdBase.self, forKey: .conversationMessageId)
        self.userId = try container.decode(EntityIdBase.self, forKey: .userId)
        self.userDisplayName = try container.decodeIfPresent(String.self, forKey: .userDisplayName)
        self.text = try container.decode(String.self, forKey: .text)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.conversationMessageId, forKey: .conversationMessageId)
        try container.encode(self.userId, forKey: .userId)
        try container.encodeIfPresent(self.userDisplayName, forKey: .userDisplayName)
        try container.encode(self.text, forKey: .text)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case conversationMessageId
        case userId
        case userDisplayName
        case text
    }
}