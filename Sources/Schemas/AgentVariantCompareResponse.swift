import Foundation

/// What changed going from one variant (`fromVariantId`, the baseline) to another (`toVariantId`).
public struct AgentVariantCompareResponse: Codable, Hashable, Sendable {
    /// The variant compared from, the baseline.
    public let fromVariantId: EntityId
    /// The variant compared to.
    public let toVariantId: EntityId
    /// What changed going from `fromVariantId` to `toVariantId`.
    public let differences: AgentVariantDiff
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        fromVariantId: EntityId,
        toVariantId: EntityId,
        differences: AgentVariantDiff,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.fromVariantId = fromVariantId
        self.toVariantId = toVariantId
        self.differences = differences
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fromVariantId = try container.decode(EntityId.self, forKey: .fromVariantId)
        self.toVariantId = try container.decode(EntityId.self, forKey: .toVariantId)
        self.differences = try container.decode(AgentVariantDiff.self, forKey: .differences)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.fromVariantId, forKey: .fromVariantId)
        try container.encode(self.toVariantId, forKey: .toVariantId)
        try container.encode(self.differences, forKey: .differences)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case fromVariantId
        case toVariantId
        case differences
    }
}