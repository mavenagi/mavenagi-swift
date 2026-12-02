import Foundation

public struct AgentVariantDiff: Codable, Hashable, Sendable {
    /// Each intelligent field that differs between the two variants, oldest change first -- by the `updatedAt` of the `after` side's version of the field (for a deleted field, the version that deleted it), or of `before` when the `after` side doesn't have it. Empty when none does.
    public let intelligentFields: [IntelligentFieldDiff]
    /// Each charter that differs between the two variants, oldest change first -- by the `updatedAt` of the `after` side's version of the charter (for a deleted charter, the version that deleted it), or of `before` when the `after` side doesn't have it. Empty when none does.
    public let charters: [CharterDiff]
    /// The versioned agent settings, as each variant serves them. Absent when none differs.
    public let agentSettings: AgentSettingsDiff?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        intelligentFields: [IntelligentFieldDiff],
        charters: [CharterDiff],
        agentSettings: AgentSettingsDiff? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.intelligentFields = intelligentFields
        self.charters = charters
        self.agentSettings = agentSettings
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.intelligentFields = try container.decode([IntelligentFieldDiff].self, forKey: .intelligentFields)
        self.charters = try container.decode([CharterDiff].self, forKey: .charters)
        self.agentSettings = try container.decodeIfPresent(AgentSettingsDiff.self, forKey: .agentSettings)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.intelligentFields, forKey: .intelligentFields)
        try container.encode(self.charters, forKey: .charters)
        try container.encodeIfPresent(self.agentSettings, forKey: .agentSettings)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case intelligentFields
        case charters
        case agentSettings
    }
}