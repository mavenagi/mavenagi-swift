import Foundation

/// A single staged version of a charter within an agent variant's working set. The staged
/// content lives entirely in `payload`. Don't also extend CharterBase here -- that would put
/// its `name`, `description` and `manual` on this envelope as well as inside `payload`.
public struct CharterEdit: Codable, Hashable, Sendable {
    /// ID of the charter this edit targets
    public let entityId: EntityIdWithoutAgent
    /// Diagnostic detail about this staged edit. Informational only.
    public let debugInfo: VariantDebugInfo
    /// The staged charter content for this version.
    public let payload: CharterPayload
    /// When this edit was last staged in the variant, including a re-stage caused by an edit to its parent or a sibling's rank. Re-staging the version already staged doesn't move it.
    public let updatedAt: Date?
    /// Who last staged this edit in the variant, as `updatedAt` dates it, including a re-stage caused by an edit to its parent or a sibling's rank. Absent when no one was recorded. Shown in Agent Designer as the staged change's "Editor".
    public let updatedBy: ChangeAuthor?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        entityId: EntityIdWithoutAgent,
        debugInfo: VariantDebugInfo,
        payload: CharterPayload,
        updatedAt: Date? = nil,
        updatedBy: ChangeAuthor? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.entityId = entityId
        self.debugInfo = debugInfo
        self.payload = payload
        self.updatedAt = updatedAt
        self.updatedBy = updatedBy
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.entityId = try container.decode(EntityIdWithoutAgent.self, forKey: .entityId)
        self.debugInfo = try container.decode(VariantDebugInfo.self, forKey: .debugInfo)
        self.payload = try container.decode(CharterPayload.self, forKey: .payload)
        self.updatedAt = try container.decodeIfPresent(Date.self, forKey: .updatedAt)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.entityId, forKey: .entityId)
        try container.encode(self.debugInfo, forKey: .debugInfo)
        try container.encode(self.payload, forKey: .payload)
        try container.encodeIfPresent(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case entityId
        case debugInfo
        case payload
        case updatedAt
        case updatedBy
    }
}