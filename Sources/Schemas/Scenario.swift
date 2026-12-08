import Foundation

/// A test of an agent, owned by an app.
public struct Scenario: Codable, Hashable, Sendable {
    /// ID that uniquely identifies this scenario.
    public let scenarioId: EntityId
    /// The scenario's display name.
    public let name: String
    /// What the scenario tests.
    public let description: String?
    /// How the user behaves in the scenario's conversation. Absent when not set.
    public let behavior: String?
    /// What the conversation should achieve, which the scenario's result is judged against.
    /// Absent when not set.
    public let expectedOutcome: String?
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
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        scenarioId: EntityId,
        name: String,
        description: String? = nil,
        behavior: String? = nil,
        expectedOutcome: String? = nil,
        status: ScenarioStatus,
        data: [String: JSONValue],
        suiteIds: [EntityId],
        createdAt: Date,
        updatedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.scenarioId = scenarioId
        self.name = name
        self.description = description
        self.behavior = behavior
        self.expectedOutcome = expectedOutcome
        self.status = status
        self.data = data
        self.suiteIds = suiteIds
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.scenarioId = try container.decode(EntityId.self, forKey: .scenarioId)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.behavior = try container.decodeIfPresent(String.self, forKey: .behavior)
        self.expectedOutcome = try container.decodeIfPresent(String.self, forKey: .expectedOutcome)
        self.status = try container.decode(ScenarioStatus.self, forKey: .status)
        self.data = try container.decode([String: JSONValue].self, forKey: .data)
        self.suiteIds = try container.decode([EntityId].self, forKey: .suiteIds)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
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
        try container.encode(self.status, forKey: .status)
        try container.encode(self.data, forKey: .data)
        try container.encode(self.suiteIds, forKey: .suiteIds)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case scenarioId
        case name
        case description
        case behavior
        case expectedOutcome
        case status
        case data
        case suiteIds
        case createdAt
        case updatedAt
    }
}