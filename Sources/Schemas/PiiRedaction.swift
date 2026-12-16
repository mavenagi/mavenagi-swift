import Foundation

/// A part of a message's text that PII redaction masked.
public struct PiiRedaction: Codable, Hashable, Sendable {
    /// The PII category that matched the masked text.
    public let category: PiiCategory
    /// The index in the message's `text` of the first masked character, in UTF-16 code units, counted from 0.
    public let startIndex: Int
    /// The index in the message's `text` after the last masked character, in UTF-16 code units.
    public let endIndex: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        category: PiiCategory,
        startIndex: Int,
        endIndex: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.category = category
        self.startIndex = startIndex
        self.endIndex = endIndex
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.category = try container.decode(PiiCategory.self, forKey: .category)
        self.startIndex = try container.decode(Int.self, forKey: .startIndex)
        self.endIndex = try container.decode(Int.self, forKey: .endIndex)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.category, forKey: .category)
        try container.encode(self.startIndex, forKey: .startIndex)
        try container.encode(self.endIndex, forKey: .endIndex)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case category
        case startIndex
        case endIndex
    }
}