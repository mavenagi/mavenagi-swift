import Foundation

/// A suite to run in, and which of its scenarios.
public struct ScenarioRunTarget: Codable, Hashable, Sendable {
    /// The suite (type `SCENARIO_SUITE`) to run in. It sets up each scenario's conversation,
    /// and the app that owns it runs them. It must exist on the agent and not be deleted.
    public let suiteId: EntityIdWithoutAgent
    /// Scenarios (type `SCENARIO`) in the suite to run, whatever their status: 1 to 1,000,
    /// each existing on the agent and not deleted. Omit to run the suite's `ACTIVE` scenarios.
    public let scenarioIds: [EntityIdWithoutAgent]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        suiteId: EntityIdWithoutAgent,
        scenarioIds: [EntityIdWithoutAgent]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.suiteId = suiteId
        self.scenarioIds = scenarioIds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.suiteId = try container.decode(EntityIdWithoutAgent.self, forKey: .suiteId)
        self.scenarioIds = try container.decodeIfPresent([EntityIdWithoutAgent].self, forKey: .scenarioIds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.suiteId, forKey: .suiteId)
        try container.encodeIfPresent(self.scenarioIds, forKey: .scenarioIds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case suiteId
        case scenarioIds
    }
}