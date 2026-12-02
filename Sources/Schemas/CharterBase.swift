import Foundation

public struct CharterBase: Codable, Hashable, Sendable {
    /// Display name for this charter or group. At most 64 characters; a longer name is rejected with a 400.
    public let name: String
    /// On a write request, the agent variant to stage the write in. On a response, it is set
    /// only on each side of a working-set diff, naming the variant that side comes from; every
    /// other charter response, and every staged-edit payload, leaves it unset.
    /// 
    /// While charters are versioned for the agent, a write is staged in this variant's
    /// working set rather than applied to the agent's live configuration, and a write that
    /// names no variant is rejected with `VARIANT_REQUIRED`. While they aren't, a write that
    /// names a variant is rejected. An unknown variant is a 404.
    public let variantId: EntityIdWithoutAgent?
    /// A plain text description of this charter, at most 1,024 characters. If not set, existing description is preserved if present.
    public let description: String?
    /// Optional additional natural language instruction text when this
    /// charter matches. Manuals concatenate with ancestor charter manuals
    /// before delivery. Its length is limited, and a longer manual is
    /// rejected with a 400 whose message gives the limit; split longer
    /// instructions across charters.
    /// 
    /// If not set, existing manual is preserved if present.
    /// 
    /// Shown in Agent Designer as "Manual", or "Return text" when `type` is `STRICT_RETURN`.
    public let manual: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String,
        variantId: EntityIdWithoutAgent? = nil,
        description: String? = nil,
        manual: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.variantId = variantId
        self.description = description
        self.manual = manual
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.variantId = try container.decodeIfPresent(EntityIdWithoutAgent.self, forKey: .variantId)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.manual = try container.decodeIfPresent(String.self, forKey: .manual)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.variantId, forKey: .variantId)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.manual, forKey: .manual)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case variantId
        case description
        case manual
    }
}