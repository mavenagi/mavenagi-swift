import Foundation

public struct TrafficRule: Codable, Hashable, Sendable {
    /// The unique identifier of the agent variant associated with the traffic configuration.
    public let variantId: EntityId
    /// The percentage of traffic that should be routed according to this rule, from 0 to 100 (5 is 5%). A revision's rules sum to 100.
    public let percentage: Double
    /// The condition that determines when this rule applies. Only `all`, which applies the rule to every new conversation, is accepted today; any other value is rejected with a 400.
    public let condition: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        variantId: EntityId,
        percentage: Double,
        condition: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.variantId = variantId
        self.percentage = percentage
        self.condition = condition
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.variantId = try container.decode(EntityId.self, forKey: .variantId)
        self.percentage = try container.decode(Double.self, forKey: .percentage)
        self.condition = try container.decode(String.self, forKey: .condition)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.variantId, forKey: .variantId)
        try container.encode(self.percentage, forKey: .percentage)
        try container.encode(self.condition, forKey: .condition)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case variantId
        case percentage
        case condition
    }
}