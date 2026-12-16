import Foundation

/// A test of an agent, owned by an app.
public struct Scenario: Codable, Hashable, Sendable {
    /// ID that uniquely identifies this scenario.
    public let scenarioId: EntityId
    /// The scenario's display name.
    public let name: String
    /// What the scenario tests.
    public let description: String?
    /// How the user behaves in the scenario's conversation. Absent when not set. See
    /// `behavior` on patch for how Maven's runner uses it.
    public let behavior: String?
    /// What the conversation should achieve, which the scenario's result is judged against.
    /// Absent when not set. See `expectedOutcome` on patch for what Maven's runner can judge.
    public let expectedOutcome: String?
    /// The conversation setup this scenario runs with in place of its suite's. Absent when not
    /// set, and the scenario runs with its suite's.
    public let conversationSetup: ScenarioConversationSetup?
    /// The user setup this scenario runs with in place of its suite's. Absent when not set, and
    /// the scenario runs with its suite's.
    public let userSetup: [ScenarioAppUserSetup]?
    /// The scenario's status.
    public let status: ScenarioStatus
    /// The owning app's setup for the scenario.
    public let data: [String: JSONValue]
    /// The suites this scenario is in. Deleted suites are left out.
    public let suiteIds: [EntityId]
    /// When the scenario was created.
    public let createdAt: Date
    /// When the scenario was last updated.
    public let updatedAt: Date
    /// Who created the scenario. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Who last changed the scenario, as `updatedAt` dates it. Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        scenarioId: EntityId,
        name: String,
        description: String? = nil,
        behavior: String? = nil,
        expectedOutcome: String? = nil,
        conversationSetup: ScenarioConversationSetup? = nil,
        userSetup: [ScenarioAppUserSetup]? = nil,
        status: ScenarioStatus,
        data: [String: JSONValue],
        suiteIds: [EntityId],
        createdAt: Date,
        updatedAt: Date,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.scenarioId = scenarioId
        self.name = name
        self.description = description
        self.behavior = behavior
        self.expectedOutcome = expectedOutcome
        self.conversationSetup = conversationSetup
        self.userSetup = userSetup
        self.status = status
        self.data = data
        self.suiteIds = suiteIds
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.scenarioId = try container.decode(EntityId.self, forKey: .scenarioId)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.behavior = try container.decodeIfPresent(String.self, forKey: .behavior)
        self.expectedOutcome = try container.decodeIfPresent(String.self, forKey: .expectedOutcome)
        self.conversationSetup = try container.decodeIfPresent(ScenarioConversationSetup.self, forKey: .conversationSetup)
        self.userSetup = try container.decodeIfPresent([ScenarioAppUserSetup].self, forKey: .userSetup)
        self.status = try container.decode(ScenarioStatus.self, forKey: .status)
        self.data = try container.decode([String: JSONValue].self, forKey: .data)
        self.suiteIds = try container.decode([EntityId].self, forKey: .suiteIds)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.scenarioId, forKey: .scenarioId)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.behavior, forKey: .behavior)
        try container.encodeIfPresent(self.expectedOutcome, forKey: .expectedOutcome)
        try container.encodeIfPresent(self.conversationSetup, forKey: .conversationSetup)
        try container.encodeIfPresent(self.userSetup, forKey: .userSetup)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.data, forKey: .data)
        try container.encode(self.suiteIds, forKey: .suiteIds)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case scenarioId
        case name
        case description
        case behavior
        case expectedOutcome
        case conversationSetup
        case userSetup
        case status
        case data
        case suiteIds
        case createdAt
        case updatedAt
        case createdBy
        case updatedBy
    }
}