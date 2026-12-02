import Foundation

public struct AgentVariantTraffic: Codable, Hashable, Sendable {
    /// Whether the variant is live -- ACTIVE, with an allocation in the agent's latest traffic configuration revision.
    public let hasLiveTraffic: Bool
    /// The traffic the latest revision routes to the variant. Absent when it routes none, whether the variant has no rule there or a rule at 0.
    public let allocation: TrafficAllocation?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        hasLiveTraffic: Bool,
        allocation: TrafficAllocation? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.hasLiveTraffic = hasLiveTraffic
        self.allocation = allocation
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.hasLiveTraffic = try container.decode(Bool.self, forKey: .hasLiveTraffic)
        self.allocation = try container.decodeIfPresent(TrafficAllocation.self, forKey: .allocation)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.hasLiveTraffic, forKey: .hasLiveTraffic)
        try container.encodeIfPresent(self.allocation, forKey: .allocation)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case hasLiveTraffic
        case allocation
    }
}