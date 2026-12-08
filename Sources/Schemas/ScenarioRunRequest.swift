import Foundation

public struct ScenarioRunRequest: Codable, Hashable, Sendable {
    /// ID that uniquely identifies this run within the calling app.
    public let runId: EntityIdBase
    /// Suites to run in and which of their scenarios, 1 to 50 targets. Each result runs in its
    /// target's suite. Required.
    public let targets: [ScenarioRunTarget]?
    /// What the run is for, at most 4,096 characters.
    public let description: String?
    /// The agent variant to run the scenarios on, instead of the one the agent's traffic rules
    /// would choose. Rejected with reason `VARIANT_NOT_ACTIVE` for an archived or deleted
    /// variant, and `VARIANT_HAS_STAGED_EDITS` for one with staged edits.
    public let variantId: EntityIdWithoutAgent?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        runId: EntityIdBase,
        targets: [ScenarioRunTarget]? = nil,
        description: String? = nil,
        variantId: EntityIdWithoutAgent? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.runId = runId
        self.targets = targets
        self.description = description
        self.variantId = variantId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.runId = try container.decode(EntityIdBase.self, forKey: .runId)
        self.targets = try container.decodeIfPresent([ScenarioRunTarget].self, forKey: .targets)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.variantId = try container.decodeIfPresent(EntityIdWithoutAgent.self, forKey: .variantId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.runId, forKey: .runId)
        try container.encodeIfPresent(self.targets, forKey: .targets)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.variantId, forKey: .variantId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case runId
        case targets
        case description
        case variantId
    }
}