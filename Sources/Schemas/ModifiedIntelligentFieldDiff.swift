import Foundation

public struct ModifiedIntelligentFieldDiff: Codable, Hashable, Sendable {
    /// The field as the `before` side has it.
    public let before: IntelligentFieldResponse
    /// The field as the `after` side has it.
    public let after: IntelligentFieldResponse
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        before: IntelligentFieldResponse,
        after: IntelligentFieldResponse,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.before = before
        self.after = after
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.before = try container.decode(IntelligentFieldResponse.self, forKey: .before)
        self.after = try container.decode(IntelligentFieldResponse.self, forKey: .after)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.before, forKey: .before)
        try container.encode(self.after, forKey: .after)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case before
        case after
    }
}