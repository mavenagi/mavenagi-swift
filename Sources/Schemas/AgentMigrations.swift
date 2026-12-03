import Foundation

/// Where an agent stands in Maven's platform migrations, one field per migration. Each field says whether the agent has moved to the new behavior.
public struct AgentMigrations: Codable, Hashable, Sendable {
    /// Whether the agent's charters decide how it answers. When false, chat conversations answer from the agent's pre-charters settings (such as the agent's `prompting.persona`, `prompting.additionalPromptText` and `prompting.rejectQuestionsWithoutKnowledge`) and skip charter evaluation. Voice calls on the consult-based voice runtime evaluate charters either way, and so do simulations that set `simulationContext.evaluateWithCharters`, where that setting is enabled. Charters can be read and edited in both states.
    /// 
    /// True for agents created through `agents.create`. Setting it to false while the agent is versioned (`versionedEntityTypes` isn't empty) is rejected with reason `CHARTER_MODE_REQUIRED`.
    /// 
    /// Shown in Agent Designer as "Charters evaluation".
    public let charterMode: Bool
    /// What is versioned for the agent: the entity types (`INTELLIGENT_FIELD`, `CHARTER`) and agent settings (`AgentSettingName`) whose changes go through agent variants. Empty when the agent isn't versioned. Maven turns versioning on; it can't be changed through the API.
    /// 
    /// A read or write of a listed entity type must name an agent variant, or it is rejected with reason `VARIANT_REQUIRED`, and a write is staged in that variant until it is committed. A listed setting is omitted from the agent, and `agents.patch` rejects a write to it; read and stage it through `getVersionedSettings` and `patchVersionedSettings`, naming a variant. A write to an unlisted one applies to the agent directly.
    public let versionedEntityTypes: JSONValue
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        charterMode: Bool,
        versionedEntityTypes: JSONValue,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.charterMode = charterMode
        self.versionedEntityTypes = versionedEntityTypes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.charterMode = try container.decode(Bool.self, forKey: .charterMode)
        self.versionedEntityTypes = try container.decode(JSONValue.self, forKey: .versionedEntityTypes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.charterMode, forKey: .charterMode)
        try container.encode(self.versionedEntityTypes, forKey: .versionedEntityTypes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case charterMode
        case versionedEntityTypes
    }
}