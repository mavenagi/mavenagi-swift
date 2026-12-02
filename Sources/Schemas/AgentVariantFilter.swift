import Foundation

public struct AgentVariantFilter: Codable, Hashable, Sendable {
    /// Only return variants in one of these statuses. Omitted or empty means ACTIVE only.
    public let statuses: [AgentVariantStatus]?
    /// Only return variants that are (true) or are not (false) live; see `AgentVariantTraffic.hasLiveTraffic`. Live implies ACTIVE, so `live: true` returns only ACTIVE variants, and none when `statuses` excludes ACTIVE.
    public let live: Bool?
    /// Only return variants whose base variant is one of these; an ID that names no variant matches nothing. An empty list is equivalent to omitting the field. Maximum 100 IDs.
    public let baseVariantIds: [EntityIdWithoutAgent]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        statuses: [AgentVariantStatus]? = nil,
        live: Bool? = nil,
        baseVariantIds: [EntityIdWithoutAgent]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.statuses = statuses
        self.live = live
        self.baseVariantIds = baseVariantIds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.statuses = try container.decodeIfPresent([AgentVariantStatus].self, forKey: .statuses)
        self.live = try container.decodeIfPresent(Bool.self, forKey: .live)
        self.baseVariantIds = try container.decodeIfPresent([EntityIdWithoutAgent].self, forKey: .baseVariantIds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.statuses, forKey: .statuses)
        try container.encodeIfPresent(self.live, forKey: .live)
        try container.encodeIfPresent(self.baseVariantIds, forKey: .baseVariantIds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case statuses
        case live
        case baseVariantIds
    }
}