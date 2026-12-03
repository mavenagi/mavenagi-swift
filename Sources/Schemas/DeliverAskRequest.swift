import Foundation

/// An agent turn to run on a conversation and deliver to the app that owns it. `type` must be `WELCOME`
/// or `PROACTIVE`; a `USER_MESSAGE` ask, which is also the default when `type` is omitted, returns a 400.
public struct DeliverAskRequest: Codable, Hashable, Sendable {
    /// Externally supplied ID to uniquely identify this message within the conversation. If a message with this ID already exists it will be reused and will not be updated.
    public let conversationMessageId: EntityIdBase
    /// What prompts this assistant response. Omit (or send USER_MESSAGE) for a normal user
    /// question — this is the backwards-compatible default. Use WELCOME for an agent-authored
    /// opener, or PROACTIVE for a message the user did not prompt.
    public let type: AskType?
    /// For USER_MESSAGE (the default) this is the user's message, in the user's own words, and
    /// is required. For WELCOME and PROACTIVE it is optional and, when provided, steers the
    /// agent's response (a directive to the agent, not the user's own words). (Changed from
    /// required to optional to support the non-user ask types — existing USER_MESSAGE callers
    /// are unaffected.)
    public let text: String?
    /// The attachments to the message. Image and PDF attachments within the LLM's size limit are sent to the LLM as additional data.
    /// Other attachments can be stored and downloaded from the API but are not sent to the LLM.
    /// The bot message, as returned by `ask` or a conversation read, lists each attachment the LLM did not see in its `warnings`.
    public let attachments: [AttachmentRequest]?
    /// Transient data which the Maven platform will not persist. This data will only be forwarded to actions taken by this ask request. For example, one may put in user tokens as transient data.
    public let transientData: [String: String]?
    /// IANA timezone identifier (e.g. "America/New_York", "Europe/London") to be used for time-based operations in the conversation.
    public let timezone: String?
    /// Key-value metadata to persist on the user message created by this request. Unlike
    /// `transientData` (which is never persisted) this is stored and returned when the message
    /// is read back via the API or dashboard, and unlike user data it is not sent to the LLM.
    /// Applied only when the message is first created — if `conversationMessageId` already
    /// exists the message is reused and its metadata is not updated. Keys and values are strings
    /// with a maximum length of 500 characters each.
    public let appMetadata: [String: String]?
    /// Externally supplied ID to uniquely identify the user that created this message
    public let userId: EntityIdBase
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        conversationMessageId: EntityIdBase,
        type: AskType? = nil,
        text: String? = nil,
        attachments: [AttachmentRequest]? = nil,
        transientData: [String: String]? = nil,
        timezone: String? = nil,
        appMetadata: [String: String]? = nil,
        userId: EntityIdBase,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.conversationMessageId = conversationMessageId
        self.type = type
        self.text = text
        self.attachments = attachments
        self.transientData = transientData
        self.timezone = timezone
        self.appMetadata = appMetadata
        self.userId = userId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.conversationMessageId = try container.decode(EntityIdBase.self, forKey: .conversationMessageId)
        self.type = try container.decodeIfPresent(AskType.self, forKey: .type)
        self.text = try container.decodeIfPresent(String.self, forKey: .text)
        self.attachments = try container.decodeIfPresent([AttachmentRequest].self, forKey: .attachments)
        self.transientData = try container.decodeIfPresent([String: String].self, forKey: .transientData)
        self.timezone = try container.decodeIfPresent(String.self, forKey: .timezone)
        self.appMetadata = try container.decodeIfPresent([String: String].self, forKey: .appMetadata)
        self.userId = try container.decode(EntityIdBase.self, forKey: .userId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.conversationMessageId, forKey: .conversationMessageId)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.text, forKey: .text)
        try container.encodeIfPresent(self.attachments, forKey: .attachments)
        try container.encodeIfPresent(self.transientData, forKey: .transientData)
        try container.encodeIfPresent(self.timezone, forKey: .timezone)
        try container.encodeIfPresent(self.appMetadata, forKey: .appMetadata)
        try container.encode(self.userId, forKey: .userId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case conversationMessageId
        case type
        case text
        case attachments
        case transientData
        case timezone
        case appMetadata
        case userId
    }
}