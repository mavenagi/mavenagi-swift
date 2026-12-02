import Foundation

public struct TrafficFraction: Codable, Hashable, Sendable {
    /// The share of traffic, above 0 and at most 1 (0.05 is 5%).
    public let fraction: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        fraction: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.fraction = fraction
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fraction = try container.decode(Double.self, forKey: .fraction)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.fraction, forKey: .fraction)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case fraction
    }
}