import Foundation

public struct UpdateTrafficConfigRequest: Codable, Hashable, Sendable {
    /// The revision sequence number the caller last observed. Required once a traffic configuration already exists for the agent; acts as a compare-and-swap guard so a stale caller can't blindly overwrite a revision it never observed.
    public let expectedRevisionSequence: Int64?
    /// The list of traffic rules to define how traffic is routed to the agent variant.
    public let rules: [TrafficRule]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        expectedRevisionSequence: Int64? = nil,
        rules: [TrafficRule],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.expectedRevisionSequence = expectedRevisionSequence
        self.rules = rules
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.expectedRevisionSequence = try container.decodeIfPresent(Int64.self, forKey: .expectedRevisionSequence)
        self.rules = try container.decode([TrafficRule].self, forKey: .rules)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.expectedRevisionSequence, forKey: .expectedRevisionSequence)
        try container.encode(self.rules, forKey: .rules)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case expectedRevisionSequence
        case rules
    }
}