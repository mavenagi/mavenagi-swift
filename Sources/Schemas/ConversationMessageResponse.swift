import Foundation

public enum ConversationMessageResponse: Codable, Hashable, Sendable {
    case bot(Bot)
    case user(User)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .type)
        switch discriminant {
        case "bot":
            self = .bot(try Bot(from: decoder))
        case "user":
            self = .user(try User(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        switch self {
        case .bot(let data):
            try data.encode(to: encoder)
        case .user(let data):
            try data.encode(to: encoder)
        }
    }

    public struct User: Codable, Hashable, Sendable {
        public let type: String = "user"
        /// ID that uniquely identifies the user that created this message
        public let userId: EntityIdBase
        /// The text of the message. Cannot be empty
        public let text: String
        public let userMessageType: UserConversationMessageType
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
        /// The language of the message in ISO 639-1 code format
        public let language: String?
        /// The attachments associated with the message
        public let attachments: [AttachmentResponse]
        /// The ID of the agent user that created this message. More detail can be fetched via the agent user APIs. Will be empty only for legacy conversations.
        public let agentUserId: String?
        /// The display name of the user who created this message. Only available for users who have saved name information.
        public let userDisplayName: String?
        /// The delivery status of the message. Only applicable to messages sent via the deliverMessage API.
        /// All other messages have an `UNKNOWN` status.
        /// 
        /// * `SENT`: The message has been sent to the user.
        /// * `FAILED`: The message sending encountered an error.
        /// * `UNKNOWN`: The message status is unknown.
        public let status: MessageStatus
        /// Who sent the request that added this message. This is the caller, such as an app or a person signed in through one, not necessarily the user in `userId`. Absent when no one was recorded.
        public let createdBy: ChangeAuthor?
        /// Who last changed this message, as `updatedAt` dates it. Absent when no one was recorded.
        public let updatedBy: ChangeAuthor?
        /// Only present on newer messaged where `userMessageType` is `USER`.
        /// Indicates the state of the answer to the user message.
        /// 
        /// - `NOT_ASKED`: An answer was not requested for this user message.
        /// - `LLM_ENABLED`: An answer was requested for this user message and the LLM was enabled.
        /// - `LLM_DISABLED`: An answer was requested for this user message and the LLM was disabled.
        public let responseState: UserMessageResponseState?
        /// The timezone supplied with the creating request and used for the message's time-based
        /// operations, normally an IANA identifier (e.g. "America/New_York", "Europe/London").
        /// Absent when the request did not supply one, in which case the agent's default timezone
        /// applied.
        public let timezone: String?
        /// What Maven did to this message when it received it. Only present on the getConversation
        /// request, unless it passes `includeLogic=false`. Absent when Maven recorded nothing about
        /// the message.
        public let logic: UserMessageLogic?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            userId: EntityIdBase,
            text: String,
            userMessageType: UserConversationMessageType,
            createdAt: Date? = nil,
            updatedAt: Date? = nil,
            appMetadata: [String: String]? = nil,
            conversationMessageId: EntityId,
            language: String? = nil,
            attachments: [AttachmentResponse],
            agentUserId: String? = nil,
            userDisplayName: String? = nil,
            status: MessageStatus,
            createdBy: ChangeAuthor? = nil,
            updatedBy: ChangeAuthor? = nil,
            responseState: UserMessageResponseState? = nil,
            timezone: String? = nil,
            logic: UserMessageLogic? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.userId = userId
            self.text = text
            self.userMessageType = userMessageType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.appMetadata = appMetadata
            self.conversationMessageId = conversationMessageId
            self.language = language
            self.attachments = attachments
            self.agentUserId = agentUserId
            self.userDisplayName = userDisplayName
            self.status = status
            self.createdBy = createdBy
            self.updatedBy = updatedBy
            self.responseState = responseState
            self.timezone = timezone
            self.logic = logic
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.userId = try container.decode(EntityIdBase.self, forKey: .userId)
            self.text = try container.decode(String.self, forKey: .text)
            self.userMessageType = try container.decode(UserConversationMessageType.self, forKey: .userMessageType)
            self.createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt)
            self.updatedAt = try container.decodeIfPresent(Date.self, forKey: .updatedAt)
            self.appMetadata = try container.decodeIfPresent([String: String].self, forKey: .appMetadata)
            self.conversationMessageId = try container.decode(EntityId.self, forKey: .conversationMessageId)
            self.language = try container.decodeIfPresent(String.self, forKey: .language)
            self.attachments = try container.decode([AttachmentResponse].self, forKey: .attachments)
            self.agentUserId = try container.decodeIfPresent(String.self, forKey: .agentUserId)
            self.userDisplayName = try container.decodeIfPresent(String.self, forKey: .userDisplayName)
            self.status = try container.decode(MessageStatus.self, forKey: .status)
            self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
            self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
            self.responseState = try container.decodeIfPresent(UserMessageResponseState.self, forKey: .responseState)
            self.timezone = try container.decodeIfPresent(String.self, forKey: .timezone)
            self.logic = try container.decodeIfPresent(UserMessageLogic.self, forKey: .logic)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.userId, forKey: .userId)
            try container.encode(self.text, forKey: .text)
            try container.encode(self.userMessageType, forKey: .userMessageType)
            try container.encodeIfPresent(self.createdAt, forKey: .createdAt)
            try container.encodeIfPresent(self.updatedAt, forKey: .updatedAt)
            try container.encodeIfPresent(self.appMetadata, forKey: .appMetadata)
            try container.encode(self.conversationMessageId, forKey: .conversationMessageId)
            try container.encodeIfPresent(self.language, forKey: .language)
            try container.encode(self.attachments, forKey: .attachments)
            try container.encodeIfPresent(self.agentUserId, forKey: .agentUserId)
            try container.encodeIfPresent(self.userDisplayName, forKey: .userDisplayName)
            try container.encode(self.status, forKey: .status)
            try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
            try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
            try container.encodeIfPresent(self.responseState, forKey: .responseState)
            try container.encodeIfPresent(self.timezone, forKey: .timezone)
            try container.encodeIfPresent(self.logic, forKey: .logic)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case userId
            case text
            case userMessageType
            case createdAt
            case updatedAt
            case appMetadata
            case conversationMessageId
            case language
            case attachments
            case agentUserId
            case userDisplayName
            case status
            case createdBy
            case updatedBy
            case responseState
            case timezone
            case logic
        }
    }

    public struct Bot: Codable, Hashable, Sendable {
        public let type: String = "bot"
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
            try container.encode(self.type, forKey: .type)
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
            case type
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

    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}