import Foundation

/// The traffic a rule routes to a variant. Only a fraction of all traffic today; conditional allocations may be added as further members.
/// 
/// Switch on `type`, and treat a type you don't recognize as an allocation you can't describe, not as no traffic.
public enum TrafficAllocation: Codable, Hashable, Sendable {
    /// A fraction of all of the agent's traffic.
    case fraction(Fraction)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .type)
        switch discriminant {
        case "fraction":
            self = .fraction(try Fraction(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        switch self {
        case .fraction(let data):
            try data.encode(to: encoder)
        }
    }

    /// A fraction of all of the agent's traffic.
    public struct Fraction: Codable, Hashable, Sendable {
        public let type: String = "fraction"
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
            try container.encode(self.type, forKey: .type)
            try container.encode(self.fraction, forKey: .fraction)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case fraction
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}