import Foundation

/// Request to create a new agent variant, optionally based on an existing variant.
public struct AgentVariantRequest: Codable, Hashable, Sendable {
    /// ID that uniquely identifies an optional base agent variant to fork from. If empty, a new variant is created.
    public let baseVariantId: EntityIdWithoutAgent?
    /// A reference ID for the agent variant to be created or updated.
    public let variantId: EntityIdBase
    /// The agent variant's title. Must not be blank.
    public let title: String
    /// The agent variant's description. Omit for none. On an update, omitting it clears the stored description.
    public let description: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        baseVariantId: EntityIdWithoutAgent? = nil,
        variantId: EntityIdBase,
        title: String,
        description: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.baseVariantId = baseVariantId
        self.variantId = variantId
        self.title = title
        self.description = description
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.baseVariantId = try container.decodeIfPresent(EntityIdWithoutAgent.self, forKey: .baseVariantId)
        self.variantId = try container.decode(EntityIdBase.self, forKey: .variantId)
        self.title = try container.decode(String.self, forKey: .title)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.baseVariantId, forKey: .baseVariantId)
        try container.encode(self.variantId, forKey: .variantId)
        try container.encode(self.title, forKey: .title)
        try container.encodeIfPresent(self.description, forKey: .description)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case baseVariantId
        case variantId
        case title
        case description
    }
}