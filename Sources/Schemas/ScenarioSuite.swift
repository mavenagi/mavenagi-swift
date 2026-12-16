import Foundation

/// A named group of scenarios, owned by an app.
public struct ScenarioSuite: Codable, Hashable, Sendable {
    /// ID that uniquely identifies this suite.
    public let suiteId: EntityId
    /// The suite's display name.
    public let name: String
    /// What the suite covers.
    public let description: String?
    /// The suite's status.
    public let status: ScenarioStatus
    /// How each conversation the suite's scenarios run in is set up. Absent when not set.
    public let conversationSetup: ScenarioConversationSetup?
    /// The app users each conversation's user starts with, one per app. Absent when not set.
    public let userSetup: [ScenarioAppUserSetup]?
    /// The owning app's settings for the suite.
    public let data: [String: JSONValue]
    /// When the suite was created.
    public let createdAt: Date
    /// When the suite was last updated.
    public let updatedAt: Date
    /// Who created the suite. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Who last changed the suite, as `updatedAt` dates it. Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        suiteId: EntityId,
        name: String,
        description: String? = nil,
        status: ScenarioStatus,
        conversationSetup: ScenarioConversationSetup? = nil,
        userSetup: [ScenarioAppUserSetup]? = nil,
        data: [String: JSONValue],
        createdAt: Date,
        updatedAt: Date,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.suiteId = suiteId
        self.name = name
        self.description = description
        self.status = status
        self.conversationSetup = conversationSetup
        self.userSetup = userSetup
        self.data = data
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.suiteId = try container.decode(EntityId.self, forKey: .suiteId)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.status = try container.decode(ScenarioStatus.self, forKey: .status)
        self.conversationSetup = try container.decodeIfPresent(ScenarioConversationSetup.self, forKey: .conversationSetup)
        self.userSetup = try container.decodeIfPresent([ScenarioAppUserSetup].self, forKey: .userSetup)
        self.data = try container.decode([String: JSONValue].self, forKey: .data)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.suiteId, forKey: .suiteId)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.conversationSetup, forKey: .conversationSetup)
        try container.encodeIfPresent(self.userSetup, forKey: .userSetup)
        try container.encode(self.data, forKey: .data)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case suiteId
        case name
        case description
        case status
        case conversationSetup
        case userSetup
        case data
        case createdAt
        case updatedAt
        case createdBy
        case updatedBy
    }
}