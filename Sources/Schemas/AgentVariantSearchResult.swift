import Foundation

public struct AgentVariantSearchResult: Codable, Hashable, Sendable {
    /// The unique identifier of the agent variant.
    public let variantId: EntityId
    /// The current status of the agent variant (e.g., ACTIVE, INACTIVE, DELETED).
    public let status: AgentVariantStatus
    /// An optional title for the agent variant.
    public let title: String?
    /// An optional description for the agent variant.
    public let description: String?
    /// The unique identifier of the base agent variant, if applicable.
    public let baseVariantId: EntityId?
    /// The variant whose staged edits `commit` turned into this one. It may since have been archived or deleted. Absent for a variant that wasn't made by `commit`, and for variants committed before this field existed.
    public let committedFromVariantId: EntityId?
    /// Advances on every change to the variant's working set (a staged edit, an un-staged one, a discard, or a commit that clears it). Pass it back as `expectedWorkingSetRevision` to act only on the working set you read.
    public let workingSetRevision: Int64
    /// The date and time the agent variant was created
    public let createdAt: Date?
    /// Who created the agent variant. Absent when no one was recorded. A deleted variant brought back by `createOrUpdate` keeps its original creator. A variant made by `commit` names whoever made the commit. An agent's first variant names whoever's request set up versioning for it, or reads "Anonymous" when background setup created it, so for an agent created before versioning it is not necessarily the agent's creator.
    public let createdBy: ChangeAuthor?
    /// When the agent variant last changed. It moves when `createOrUpdate` or `patch` changes the variant's title, description, or status (archiving, unarchiving, or bringing back a deleted variant), when `delete` deletes it (including when it is a descendant of the deleted variant), and whenever `workingSetRevision` advances (a staged edit, an un-staged one, a discard, or a commit that clears its working set). A traffic change doesn't move it. A variant made by `commit` starts with its `createdAt`.
    public let updatedAt: Date?
    /// Who last changed the agent variant, as `updatedAt` dates it, so it also names whoever last staged, un-staged, or discarded an edit in the variant. A variant made by `commit` starts with whoever made the commit. Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// The variant's traffic in the agent's latest traffic configuration revision.
    public let traffic: AgentVariantTraffic
    /// The number of edits staged in the variant's working set. Includes staged deletions. Shown in Agent Designer as "Unpublished changes".
    public let stagedEditCount: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        variantId: EntityId,
        status: AgentVariantStatus,
        title: String? = nil,
        description: String? = nil,
        baseVariantId: EntityId? = nil,
        committedFromVariantId: EntityId? = nil,
        workingSetRevision: Int64,
        createdAt: Date? = nil,
        createdBy: ChangeAuthor? = nil,
        updatedAt: Date? = nil,
        updatedBy: ChangeAuthor? = nil,
        traffic: AgentVariantTraffic,
        stagedEditCount: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.variantId = variantId
        self.status = status
        self.title = title
        self.description = description
        self.baseVariantId = baseVariantId
        self.committedFromVariantId = committedFromVariantId
        self.workingSetRevision = workingSetRevision
        self.createdAt = createdAt
        self.createdBy = createdBy
        self.updatedAt = updatedAt
        self.updatedBy = updatedBy
        self.traffic = traffic
        self.stagedEditCount = stagedEditCount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.variantId = try container.decode(EntityId.self, forKey: .variantId)
        self.status = try container.decode(AgentVariantStatus.self, forKey: .status)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.baseVariantId = try container.decodeIfPresent(EntityId.self, forKey: .baseVariantId)
        self.committedFromVariantId = try container.decodeIfPresent(EntityId.self, forKey: .committedFromVariantId)
        self.workingSetRevision = try container.decode(Int64.self, forKey: .workingSetRevision)
        self.createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedAt = try container.decodeIfPresent(Date.self, forKey: .updatedAt)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.traffic = try container.decode(AgentVariantTraffic.self, forKey: .traffic)
        self.stagedEditCount = try container.decode(Int.self, forKey: .stagedEditCount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.variantId, forKey: .variantId)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.title, forKey: .title)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.baseVariantId, forKey: .baseVariantId)
        try container.encodeIfPresent(self.committedFromVariantId, forKey: .committedFromVariantId)
        try container.encode(self.workingSetRevision, forKey: .workingSetRevision)
        try container.encodeIfPresent(self.createdAt, forKey: .createdAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
        try container.encode(self.traffic, forKey: .traffic)
        try container.encode(self.stagedEditCount, forKey: .stagedEditCount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case variantId
        case status
        case title
        case description
        case baseVariantId
        case committedFromVariantId
        case workingSetRevision
        case createdAt
        case createdBy
        case updatedAt
        case updatedBy
        case traffic
        case stagedEditCount
    }
}