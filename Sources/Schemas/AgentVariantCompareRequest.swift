import Foundation

/// Request to compare two agent variants: what changed going from `fromVariantId` to `toVariantId`.
public struct AgentVariantCompareRequest: Codable, Hashable, Sendable {
    /// The variant to compare from, the baseline. Each difference's `before` is the field as this variant has it.
    public let fromVariantId: EntityIdWithoutAgent
    /// The variant to compare to. Each difference's `after` is the field as this variant has it.
    public let toVariantId: EntityIdWithoutAgent
    /// The unique identifier of an entity to filter the differences for, so `agentSettings` is absent. Can't be combined with `setting`. If neither is provided, all differences will be returned.
    public let entityId: EntityIdWithoutAgent?
    /// The one versioned agent setting to filter the differences for, so `intelligentFields` and `charters` are empty. Can't be combined with `entityId`.
    public let setting: AgentSettingName?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        fromVariantId: EntityIdWithoutAgent,
        toVariantId: EntityIdWithoutAgent,
        entityId: EntityIdWithoutAgent? = nil,
        setting: AgentSettingName? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.fromVariantId = fromVariantId
        self.toVariantId = toVariantId
        self.entityId = entityId
        self.setting = setting
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fromVariantId = try container.decode(EntityIdWithoutAgent.self, forKey: .fromVariantId)
        self.toVariantId = try container.decode(EntityIdWithoutAgent.self, forKey: .toVariantId)
        self.entityId = try container.decodeIfPresent(EntityIdWithoutAgent.self, forKey: .entityId)
        self.setting = try container.decodeIfPresent(AgentSettingName.self, forKey: .setting)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.fromVariantId, forKey: .fromVariantId)
        try container.encode(self.toVariantId, forKey: .toVariantId)
        try container.encodeIfPresent(self.entityId, forKey: .entityId)
        try container.encodeIfPresent(self.setting, forKey: .setting)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case fromVariantId
        case toVariantId
        case entityId
        case setting
    }
}