import Foundation

/// A revision of the agent's traffic configuration -- how its live traffic is split across its variants. Every variant with a share serves; there is no production or default variant.
public struct TrafficConfigResponse: Codable, Hashable, Sendable {
    /// The unique identifier of the traffic configuration.
    public let trafficConfigId: EntityId
    /// The revision sequence number of the traffic configuration, indicating its version.
    public let revisionSequence: Int64
    /// The list of traffic rules that define how traffic is routed to the agent variant.
    public let rules: [TrafficRule]
    /// The date and time when this revision was created.
    public let createdAt: Date
    /// Who made this revision. Absent when no one was recorded. An agent's first revision (revisionSequence 0) names whoever made the request that set up its first variant, which for an agent created before versioning is not necessarily the agent's creator.
    public let createdBy: ChangeAuthor?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        trafficConfigId: EntityId,
        revisionSequence: Int64,
        rules: [TrafficRule],
        createdAt: Date,
        createdBy: ChangeAuthor? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.trafficConfigId = trafficConfigId
        self.revisionSequence = revisionSequence
        self.rules = rules
        self.createdAt = createdAt
        self.createdBy = createdBy
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.trafficConfigId = try container.decode(EntityId.self, forKey: .trafficConfigId)
        self.revisionSequence = try container.decode(Int64.self, forKey: .revisionSequence)
        self.rules = try container.decode([TrafficRule].self, forKey: .rules)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.trafficConfigId, forKey: .trafficConfigId)
        try container.encode(self.revisionSequence, forKey: .revisionSequence)
        try container.encode(self.rules, forKey: .rules)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case trafficConfigId
        case revisionSequence
        case rules
        case createdAt
        case createdBy
    }
}