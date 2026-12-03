import Foundation

/// A single computed value for an intelligent field on a specific entity
public struct IntelligentFieldValueResponse: Codable, Hashable, Sendable {
    /// The intelligent field that this value belongs to
    public let fieldId: EntityId
    /// Display name of the intelligent field
    public let name: String
    /// The entity this value is for
    public let entityId: EntityId
    /// The computed value (typed according to validationType)
    public let value: JSONValue?
    /// Optional model-provided confidence for the value
    public let confidence: Double?
    /// Optional short rationale/explanation from the model
    public let rationale: String?
    /// The date and time this value was computed
    public let createdAt: Date?
    /// Who recorded this value. Most values are computed in the background and read "Maven AGI"
    /// with no `actingAppId`. A value computed for a caller's request can name that caller
    /// instead, or read "Anonymous" when it was saved with no signed-in caller. Only
    /// `intelligentFields.searchValues` returns it; the values a conversation or agent user
    /// response carries come from the search index, which stores no author, so they never have
    /// it. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        fieldId: EntityId,
        name: String,
        entityId: EntityId,
        value: JSONValue? = nil,
        confidence: Double? = nil,
        rationale: String? = nil,
        createdAt: Date? = nil,
        createdBy: ChangeAuthor? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.fieldId = fieldId
        self.name = name
        self.entityId = entityId
        self.value = value
        self.confidence = confidence
        self.rationale = rationale
        self.createdAt = createdAt
        self.createdBy = createdBy
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fieldId = try container.decode(EntityId.self, forKey: .fieldId)
        self.name = try container.decode(String.self, forKey: .name)
        self.entityId = try container.decode(EntityId.self, forKey: .entityId)
        self.value = try container.decodeIfPresent(JSONValue.self, forKey: .value)
        self.confidence = try container.decodeIfPresent(Double.self, forKey: .confidence)
        self.rationale = try container.decodeIfPresent(String.self, forKey: .rationale)
        self.createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.fieldId, forKey: .fieldId)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.entityId, forKey: .entityId)
        try container.encodeIfPresent(self.value, forKey: .value)
        try container.encodeIfPresent(self.confidence, forKey: .confidence)
        try container.encodeIfPresent(self.rationale, forKey: .rationale)
        try container.encodeIfPresent(self.createdAt, forKey: .createdAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case fieldId
        case name
        case entityId
        case value
        case confidence
        case rationale
        case createdAt
        case createdBy
    }
}