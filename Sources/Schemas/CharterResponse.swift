import Foundation

public struct CharterResponse: Codable, Hashable, Sendable {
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
    /// ID that uniquely identifies this charter.
    public let charterId: EntityId
    /// The ID of the parent charter. Empty for root-level charters.
    /// 
    /// Charter hierarchies are acyclic, so following this field repeatedly always reaches a
    /// root-level charter in a finite number of steps. A charter is never its own ancestor, and
    /// callers walking the chain do not need their own cycle guard.
    public let parentCharterId: EntityId?
    /// The IDs of direct child charters, in their userRank order.
    public let childCharterIds: [EntityId]
    /// The rule controlling when this charter applies. Empty means wildcard (always matches).
    /// 
    /// Shown in Agent Designer as the charter's "Segment". A null precondition shows as "All conversations".
    public let precondition: PreconditionResponse?
    /// The lifecycle status of this charter.
    public let status: CharterStatus
    /// The behavioral mode for this charter. Defaults to STANDARD.
    public let type: CharterType?
    /// Whether this charter's children mutually exclude each other. Defaults to DEFAULT.
    public let childrenExclusionPolicy: CharterChildrenExclusionPolicy?
    /// User-defined rank among siblings. Lower rank = higher priority. When multiple charters
    /// in the same leaf group match, the lowest-rank ACTIVE charter is applied.
    /// Auto-assigned as `max(siblings.userRank) + 1` (0 if no siblings) when not explicitly set.
    public let userRank: Int
    /// Context items (knowledge bases and actions) this charter makes available.
    public let references: CharterReferences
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
        name: String,
        variantId: EntityIdWithoutAgent? = nil,
        description: String? = nil,
        manual: String? = nil,
        charterId: EntityId,
        parentCharterId: EntityId? = nil,
        childCharterIds: [EntityId],
        precondition: PreconditionResponse? = nil,
        status: CharterStatus,
        type: CharterType? = nil,
        childrenExclusionPolicy: CharterChildrenExclusionPolicy? = nil,
        userRank: Int,
        references: CharterReferences,
        createdAt: Date,
        updatedAt: Date,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.variantId = variantId
        self.description = description
        self.manual = manual
        self.charterId = charterId
        self.parentCharterId = parentCharterId
        self.childCharterIds = childCharterIds
        self.precondition = precondition
        self.status = status
        self.type = type
        self.childrenExclusionPolicy = childrenExclusionPolicy
        self.userRank = userRank
        self.references = references
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.variantId = try container.decodeIfPresent(EntityIdWithoutAgent.self, forKey: .variantId)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.manual = try container.decodeIfPresent(String.self, forKey: .manual)
        self.charterId = try container.decode(EntityId.self, forKey: .charterId)
        self.parentCharterId = try container.decodeIfPresent(EntityId.self, forKey: .parentCharterId)
        self.childCharterIds = try container.decode([EntityId].self, forKey: .childCharterIds)
        self.precondition = try container.decodeIfPresent(PreconditionResponse.self, forKey: .precondition)
        self.status = try container.decode(CharterStatus.self, forKey: .status)
        self.type = try container.decodeIfPresent(CharterType.self, forKey: .type)
        self.childrenExclusionPolicy = try container.decodeIfPresent(CharterChildrenExclusionPolicy.self, forKey: .childrenExclusionPolicy)
        self.userRank = try container.decode(Int.self, forKey: .userRank)
        self.references = try container.decode(CharterReferences.self, forKey: .references)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.variantId, forKey: .variantId)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.manual, forKey: .manual)
        try container.encode(self.charterId, forKey: .charterId)
        try container.encodeIfPresent(self.parentCharterId, forKey: .parentCharterId)
        try container.encode(self.childCharterIds, forKey: .childCharterIds)
        try container.encodeIfPresent(self.precondition, forKey: .precondition)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.childrenExclusionPolicy, forKey: .childrenExclusionPolicy)
        try container.encode(self.userRank, forKey: .userRank)
        try container.encode(self.references, forKey: .references)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case variantId
        case description
        case manual
        case charterId
        case parentCharterId
        case childCharterIds
        case precondition
        case status
        case type
        case childrenExclusionPolicy
        case userRank
        case references
        case createdAt
        case updatedAt
        case createdBy
        case updatedBy
    }
}