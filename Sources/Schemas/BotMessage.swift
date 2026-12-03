import Foundation

public struct BotMessage: Codable, Hashable, Sendable {
    /// The date and time the conversation was created
    public let createdAt: Date?
    /// The date and time the conversation was last updated
    public let updatedAt: Date?
    /// Key-value metadata for this message, supplied by the app which created the message.
    /// Useful for storing additional structured information about the message and querying
    /// for it via API or the dashboard.
    /// 
    /// Keys are strings with a maximum length of 500 characters. Values are strings with a
    /// maximum length of 500 characters.
    public let appMetadata: [String: String]?
    /// The ID that uniquely identifies this message within the conversation
    public let conversationMessageId: EntityId
    public let botMessageType: BotConversationMessageType
    public let responses: [BotResponse]
    public let metadata: BotResponseMetadata
    public let status: MessageStatus
    /// The logic that was used to generate the response. Response size may be large; only present on the getConversation request, unless it passes `includeLogic=false`.
    public let logic: BotLogic?
    /// Why the agent could not answer. Present only when `status` is `REJECTED` or `FAILED`, and absent for every other status.
    /// A `FAILED` message without a reason failed for some other cause, such as the model returning no answer.
    public let statusReason: BotMessageStatusReason?
    /// Problems the agent ran into while generating this response that did not stop it from answering,
    /// such as a user attachment the model could not read. Empty or absent when there were none.
    public let warnings: [BotMessageWarning]?
    /// Whoever's request produced this message, such as the app or person that called `ask`, rather than the agent that wrote the reply. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Who last changed this message. Saving more of a streamed reply's text can move `updatedAt` without changing it. Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        createdAt: Date? = nil,
        updatedAt: Date? = nil,
        appMetadata: [String: String]? = nil,
        conversationMessageId: EntityId,
        botMessageType: BotConversationMessageType,
        responses: [BotResponse],
        metadata: BotResponseMetadata,
        status: MessageStatus,
        logic: BotLogic? = nil,
        statusReason: BotMessageStatusReason? = nil,
        warnings: [BotMessageWarning]? = nil,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.appMetadata = appMetadata
        self.conversationMessageId = conversationMessageId
        self.botMessageType = botMessageType
        self.responses = responses
        self.metadata = metadata
        self.status = status
        self.logic = logic
        self.statusReason = statusReason
        self.warnings = warnings
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decodeIfPresent(Date.self, forKey: .updatedAt)
        self.appMetadata = try container.decodeIfPresent([String: String].self, forKey: .appMetadata)
        self.conversationMessageId = try container.decode(EntityId.self, forKey: .conversationMessageId)
        self.botMessageType = try container.decode(BotConversationMessageType.self, forKey: .botMessageType)
        self.responses = try container.decode([BotResponse].self, forKey: .responses)
        self.metadata = try container.decode(BotResponseMetadata.self, forKey: .metadata)
        self.status = try container.decode(MessageStatus.self, forKey: .status)
        self.logic = try container.decodeIfPresent(BotLogic.self, forKey: .logic)
        self.statusReason = try container.decodeIfPresent(BotMessageStatusReason.self, forKey: .statusReason)
        self.warnings = try container.decodeIfPresent([BotMessageWarning].self, forKey: .warnings)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.createdAt, forKey: .createdAt)
        try container.encodeIfPresent(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.appMetadata, forKey: .appMetadata)
        try container.encode(self.conversationMessageId, forKey: .conversationMessageId)
        try container.encode(self.botMessageType, forKey: .botMessageType)
        try container.encode(self.responses, forKey: .responses)
        try container.encode(self.metadata, forKey: .metadata)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.logic, forKey: .logic)
        try container.encodeIfPresent(self.statusReason, forKey: .statusReason)
        try container.encodeIfPresent(self.warnings, forKey: .warnings)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case createdAt
        case updatedAt
        case appMetadata
        case conversationMessageId
        case botMessageType
        case responses
        case metadata
        case status
        case logic
        case statusReason
        case warnings
        case createdBy
        case updatedBy
    }
}