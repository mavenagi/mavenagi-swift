import Foundation

public struct EntityEditResponse: Codable, Hashable, Sendable {
    /// The unique identifier of the entity with edits associated with the agent variant.
    public let entityId: EntityIdWithoutAgent
    /// The latest edit associated with the entity.
    public let edit: EntityEdit
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        entityId: EntityIdWithoutAgent,
        edit: EntityEdit,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.entityId = entityId
        self.edit = edit
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.entityId = try container.decode(EntityIdWithoutAgent.self, forKey: .entityId)
        self.edit = try container.decode(EntityEdit.self, forKey: .edit)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.entityId, forKey: .entityId)
        try container.encode(self.edit, forKey: .edit)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case entityId
        case edit
    }
}