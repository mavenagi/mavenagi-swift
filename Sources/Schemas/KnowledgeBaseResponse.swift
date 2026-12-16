import Foundation

public struct KnowledgeBaseResponse: Codable, Hashable, Sendable {
    /// The name of the knowledge base
    public let name: String
    /// Deprecated. Superseded by charters, which determine when knowledge bases and actions apply. Has no effect for agents using charters.
    /// 
    /// The preconditions that must be met for a knowledge base to be relevant to a conversation.
    public let precondition: Precondition?
    /// The date and time when the knowledge base was created.
    public let createdAt: Date
    /// The date and time when the knowledge base was last updated.
    public let updatedAt: Date
    /// Who created the knowledge base. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Who last changed the knowledge base, as `updatedAt` dates it, including Maven's own changes such as publishing a new version. Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// ID that uniquely identifies this knowledge base
    public let knowledgeBaseId: EntityId
    /// ID of the most recent knowledge base version finalized with status `SUCCEEDED`. Finalizing
    /// a version as `FAILED` or `CANCELED` does not change it. Before the first successful
    /// finalize, it names the placeholder version created with the knowledge base; the first
    /// `createKnowledgeBaseVersion` call marks that placeholder `FAILED` if it is still pending.
    /// A successfully finalized version may still be indexing, and until it publishes the agent
    /// keeps serving the version published before it.
    /// To find the serving version, call `listKnowledgeBaseVersions` and take the newest version
    /// whose `indexingState.status` is `PUBLISHED`; older versions can stay `PUBLISHED`. If none
    /// is `PUBLISHED`, take the newest version whose `status` is `SUCCEEDED` and that has no
    /// `indexingState`: it was created without versioned indexing. If there is neither, no
    /// version is serving yet.
    public let activeVersionId: EntityId?
    /// Deprecated. Do not use this field: it is not the status of the most recent version and is
    /// often inaccurate. To get the status of the latest refresh, call
    /// `listKnowledgeBaseVersions` and read the first version.
    public let mostRecentVersionStatus: KnowledgeBaseVersionStatus
    /// The type of the knowledge base. Can not be changed once created. Shown in Agent Designer as "Source".
    public let type: KnowledgeBaseType
    /// Metadata for the knowledge base.
    public let metadata: [String: String]
    /// Deprecated. Superseded by charters, which determine when knowledge bases and actions apply. Has no effect for agents using charters.
    /// 
    /// The tags of the knowledge base.
    public let tags: JSONValue
    /// Determines whether documents in the knowledge base are sent to the LLM as part of a conversation.
    public let llmInclusionStatus: LlmInclusionStatus
    /// How often the knowledge base should be refreshed.
    public let refreshFrequency: KnowledgeBaseRefreshFrequency
    /// Deprecated. Superseded by charters, which determine when knowledge bases and actions apply. Has no effect for agents using charters.
    /// 
    /// The ID of the segment that must be matched for the knowledge base to be relevant to a conversation.
    public let segmentId: EntityId?
    /// Deprecated. Superseded by charters, which determine when knowledge bases and actions apply. Has no effect for agents using charters.
    /// 
    /// The IDs of the segments that should be matched for the knowledge base to be relevant to a conversation.
    public let segmentIds: JSONValue
    /// The source URL of URL and RSS knowledge bases that was used for crawl.
    public let url: String?
    /// The indexing status of the latest version of the knowledge base.
    public let indexingState: KnowledgeBaseIndexingProgressState?
    /// Refresh progress most recently reported by the app that owns this knowledge base.
    /// Only populated while the latest version is in progress - absent once it has completed.
    public let progress: KnowledgeBaseVersionProgress?
    /// The Function versions that sync this knowledge base. Absent when the app's own handler syncs it.
    public let functionBindings: KnowledgeBaseFunctionBindings?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String,
        precondition: Precondition? = nil,
        createdAt: Date,
        updatedAt: Date,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        knowledgeBaseId: EntityId,
        activeVersionId: EntityId? = nil,
        mostRecentVersionStatus: KnowledgeBaseVersionStatus,
        type: KnowledgeBaseType,
        metadata: [String: String],
        tags: JSONValue,
        llmInclusionStatus: LlmInclusionStatus,
        refreshFrequency: KnowledgeBaseRefreshFrequency,
        segmentId: EntityId? = nil,
        segmentIds: JSONValue,
        url: String? = nil,
        indexingState: KnowledgeBaseIndexingProgressState? = nil,
        progress: KnowledgeBaseVersionProgress? = nil,
        functionBindings: KnowledgeBaseFunctionBindings? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.precondition = precondition
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.knowledgeBaseId = knowledgeBaseId
        self.activeVersionId = activeVersionId
        self.mostRecentVersionStatus = mostRecentVersionStatus
        self.type = type
        self.metadata = metadata
        self.tags = tags
        self.llmInclusionStatus = llmInclusionStatus
        self.refreshFrequency = refreshFrequency
        self.segmentId = segmentId
        self.segmentIds = segmentIds
        self.url = url
        self.indexingState = indexingState
        self.progress = progress
        self.functionBindings = functionBindings
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.precondition = try container.decodeIfPresent(Precondition.self, forKey: .precondition)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.knowledgeBaseId = try container.decode(EntityId.self, forKey: .knowledgeBaseId)
        self.activeVersionId = try container.decodeIfPresent(EntityId.self, forKey: .activeVersionId)
        self.mostRecentVersionStatus = try container.decode(KnowledgeBaseVersionStatus.self, forKey: .mostRecentVersionStatus)
        self.type = try container.decode(KnowledgeBaseType.self, forKey: .type)
        self.metadata = try container.decode([String: String].self, forKey: .metadata)
        self.tags = try container.decode(JSONValue.self, forKey: .tags)
        self.llmInclusionStatus = try container.decode(LlmInclusionStatus.self, forKey: .llmInclusionStatus)
        self.refreshFrequency = try container.decode(KnowledgeBaseRefreshFrequency.self, forKey: .refreshFrequency)
        self.segmentId = try container.decodeIfPresent(EntityId.self, forKey: .segmentId)
        self.segmentIds = try container.decode(JSONValue.self, forKey: .segmentIds)
        self.url = try container.decodeIfPresent(String.self, forKey: .url)
        self.indexingState = try container.decodeIfPresent(KnowledgeBaseIndexingProgressState.self, forKey: .indexingState)
        self.progress = try container.decodeIfPresent(KnowledgeBaseVersionProgress.self, forKey: .progress)
        self.functionBindings = try container.decodeIfPresent(KnowledgeBaseFunctionBindings.self, forKey: .functionBindings)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.precondition, forKey: .precondition)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
        try container.encode(self.knowledgeBaseId, forKey: .knowledgeBaseId)
        try container.encodeIfPresent(self.activeVersionId, forKey: .activeVersionId)
        try container.encode(self.mostRecentVersionStatus, forKey: .mostRecentVersionStatus)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.metadata, forKey: .metadata)
        try container.encode(self.tags, forKey: .tags)
        try container.encode(self.llmInclusionStatus, forKey: .llmInclusionStatus)
        try container.encode(self.refreshFrequency, forKey: .refreshFrequency)
        try container.encodeIfPresent(self.segmentId, forKey: .segmentId)
        try container.encode(self.segmentIds, forKey: .segmentIds)
        try container.encodeIfPresent(self.url, forKey: .url)
        try container.encodeIfPresent(self.indexingState, forKey: .indexingState)
        try container.encodeIfPresent(self.progress, forKey: .progress)
        try container.encodeIfPresent(self.functionBindings, forKey: .functionBindings)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case precondition
        case createdAt
        case updatedAt
        case createdBy
        case updatedBy
        case knowledgeBaseId
        case activeVersionId
        case mostRecentVersionStatus
        case type
        case metadata
        case tags
        case llmInclusionStatus
        case refreshFrequency
        case segmentId
        case segmentIds
        case url
        case indexingState
        case progress
        case functionBindings
    }
}