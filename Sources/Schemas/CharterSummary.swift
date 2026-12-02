import Foundation

/// A lightweight charter representation for search results and ancestor paths.
/// Use the get endpoint to retrieve the full charter with references, manual, and children.
public struct CharterSummary: Codable, Hashable, Sendable {
    /// ID that uniquely identifies this charter.
    public let charterId: EntityId
    /// The display name of the charter.
    public let name: String
    /// The rule controlling when this charter applies. Null means wildcard (always matches).
    /// 
    /// Shown in Agent Designer as the charter's "Segment". A null precondition shows as "All conversations".
    public let precondition: Nullable<PreconditionResponse>
    /// The ID of the parent charter. Null for root-level charters.
    public let parentCharterId: Nullable<EntityId>
    /// The lifecycle status of this charter.
    public let status: CharterStatus
    /// The behavioral mode for this charter. Defaults to STANDARD.
    public let type: CharterType?
    /// Whether this charter's children mutually exclude each other. Defaults to DEFAULT.
    public let childrenExclusionPolicy: CharterChildrenExclusionPolicy?
    /// The date and time this version of the charter was created.
    public let createdAt: Date
    /// The date and time this version of the charter was last updated.
    public let updatedAt: Date
    /// Who created this version of the charter, as `createdAt` dates it. For the published
    /// charter, that is who first created it. For a version staged in an agent variant, it is
    /// who made the edit that staged it, including a re-stage caused by an edit to its parent
    /// or a sibling's rank. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Who last changed this version of the charter, as `updatedAt` dates it. Each change made
    /// outside an agent variant updates the published charter in place, except that neither
    /// `updatedAt` nor this moves for a deletion or for a rank shift caused by a sibling's move.
    /// A version staged in a variant keeps the author it was staged with, so this is the same
    /// as `createdBy`. Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        charterId: EntityId,
        name: String,
        precondition: Nullable<PreconditionResponse>,
        parentCharterId: Nullable<EntityId>,
        status: CharterStatus,
        type: CharterType? = nil,
        childrenExclusionPolicy: CharterChildrenExclusionPolicy? = nil,
        createdAt: Date,
        updatedAt: Date,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.charterId = charterId
        self.name = name
        self.precondition = precondition
        self.parentCharterId = parentCharterId
        self.status = status
        self.type = type
        self.childrenExclusionPolicy = childrenExclusionPolicy
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.charterId = try container.decode(EntityId.self, forKey: .charterId)
        self.name = try container.decode(String.self, forKey: .name)
        self.precondition = try container.decode(Nullable<PreconditionResponse>.self, forKey: .precondition)
        self.parentCharterId = try container.decode(Nullable<EntityId>.self, forKey: .parentCharterId)
        self.status = try container.decode(CharterStatus.self, forKey: .status)
        self.type = try container.decodeIfPresent(CharterType.self, forKey: .type)
        self.childrenExclusionPolicy = try container.decodeIfPresent(CharterChildrenExclusionPolicy.self, forKey: .childrenExclusionPolicy)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.charterId, forKey: .charterId)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.precondition, forKey: .precondition)
        try container.encode(self.parentCharterId, forKey: .parentCharterId)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.childrenExclusionPolicy, forKey: .childrenExclusionPolicy)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case charterId
        case name
        case precondition
        case parentCharterId
        case status
        case type
        case childrenExclusionPolicy
        case createdAt
        case updatedAt
        case createdBy
        case updatedBy
    }
}