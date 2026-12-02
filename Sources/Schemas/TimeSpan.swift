import Foundation

/// A length of time, as a count of a unit: `{ "value": 30, "unit": "MINUTES" }`,
/// `{ "value": 3, "unit": "DAYS" }` or `{ "value": 2, "unit": "WEEKS" }`. A day is 24 hours and a
/// week 7 days, not calendar days in a timezone. Each field that takes one states its own range.
public struct TimeSpan: Codable, Hashable, Sendable {
    public let value: Int
    public let unit: TimeSpanUnit
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        value: Int,
        unit: TimeSpanUnit,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.value = value
        self.unit = unit
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.value = try container.decode(Int.self, forKey: .value)
        self.unit = try container.decode(TimeSpanUnit.self, forKey: .unit)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.value, forKey: .value)
        try container.encode(self.unit, forKey: .unit)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case value
        case unit
    }
}