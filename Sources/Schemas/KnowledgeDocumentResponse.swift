import Foundation

public struct KnowledgeDocumentResponse: Codable, Hashable, Sendable {
    /// ID that uniquely identifies this knowledge document within its knowledge base
    public let knowledgeDocumentId: EntityId
    /// ID that uniquely identifies the knowledge base version that contains this document.
    /// This may be missing on legacy documents.
    public let knowledgeBaseVersionId: EntityId?
    /// ID that uniquely identifies the knowledge base that contains this document.
    public let knowledgeBaseId: EntityId
    /// The title of the document. Will be shown as part of answers. May be missing on legacy documents.
    public let title: String?
    /// Whether the document is included in the agent's knowledge.
    public let llmInclusionStatus: LlmInclusionStatus
    /// Whether the knowledge base is included in the agent's knowledge.
    public let knowledgeBaseLlmInclusionStatus: LlmInclusionStatus
    /// The time at which this document was created.
    public let createdAt: Date
    /// The time at which this document was last modified.
    public let updatedAt: Date
    /// Who wrote this version of the document to Maven. Absent when no one was recorded. This is Maven's own record, not the source's `author`, so a document an app syncs on its own names the app.
    public let createdBy: ChangeAuthor?
    /// Who last changed this version of the document in Maven, including Maven's own processing of it, such as indexing it for search. Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// The entities this document is narrowed to. Empty for a document that is part of the
    /// agent's general knowledge.
    public let relevantEntities: JSONValue
    /// The URL of the document. Should be visible to end users. Will be shown as part of answers. Not used for crawling.
    public let url: String?
    /// The document language. Must be a valid ISO 639-1 language code.
    public let language: String?
    /// The name of the author who created this document.
    public let author: String?
    /// The current processing status of the knowledge document
    public let processingStatus: KnowledgeDocumentStatus?
    /// The content of the document in markdown format. Not shown directly to users. May be absent for asset-backed documents that have not yet been processed, or on a document GET when the document's processed form is larger than 20,000,000 bytes. When content is absent, asset.url (if present) links to the original uploaded file.
    public let content: String?
    /// If the document is associated with an asset, this will contain the asset metadata
    public let asset: AttachmentResponse?
    /// Metadata for the knowledge document. A value is a string or a list of strings.
    public let metadata: [String: KnowledgeDocumentMetadataValue]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        knowledgeDocumentId: EntityId,
        knowledgeBaseVersionId: EntityId? = nil,
        knowledgeBaseId: EntityId,
        title: String? = nil,
        llmInclusionStatus: LlmInclusionStatus,
        knowledgeBaseLlmInclusionStatus: LlmInclusionStatus,
        createdAt: Date,
        updatedAt: Date,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        relevantEntities: JSONValue,
        url: String? = nil,
        language: String? = nil,
        author: String? = nil,
        processingStatus: KnowledgeDocumentStatus? = nil,
        content: String? = nil,
        asset: AttachmentResponse? = nil,
        metadata: [String: KnowledgeDocumentMetadataValue],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.knowledgeDocumentId = knowledgeDocumentId
        self.knowledgeBaseVersionId = knowledgeBaseVersionId
        self.knowledgeBaseId = knowledgeBaseId
        self.title = title
        self.llmInclusionStatus = llmInclusionStatus
        self.knowledgeBaseLlmInclusionStatus = knowledgeBaseLlmInclusionStatus
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.relevantEntities = relevantEntities
        self.url = url
        self.language = language
        self.author = author
        self.processingStatus = processingStatus
        self.content = content
        self.asset = asset
        self.metadata = metadata
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.knowledgeDocumentId = try container.decode(EntityId.self, forKey: .knowledgeDocumentId)
        self.knowledgeBaseVersionId = try container.decodeIfPresent(EntityId.self, forKey: .knowledgeBaseVersionId)
        self.knowledgeBaseId = try container.decode(EntityId.self, forKey: .knowledgeBaseId)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.llmInclusionStatus = try container.decode(LlmInclusionStatus.self, forKey: .llmInclusionStatus)
        self.knowledgeBaseLlmInclusionStatus = try container.decode(LlmInclusionStatus.self, forKey: .knowledgeBaseLlmInclusionStatus)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.relevantEntities = try container.decode(JSONValue.self, forKey: .relevantEntities)
        self.url = try container.decodeIfPresent(String.self, forKey: .url)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.author = try container.decodeIfPresent(String.self, forKey: .author)
        self.processingStatus = try container.decodeIfPresent(KnowledgeDocumentStatus.self, forKey: .processingStatus)
        self.content = try container.decodeIfPresent(String.self, forKey: .content)
        self.asset = try container.decodeIfPresent(AttachmentResponse.self, forKey: .asset)
        self.metadata = try container.decode([String: KnowledgeDocumentMetadataValue].self, forKey: .metadata)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.knowledgeDocumentId, forKey: .knowledgeDocumentId)
        try container.encodeIfPresent(self.knowledgeBaseVersionId, forKey: .knowledgeBaseVersionId)
        try container.encode(self.knowledgeBaseId, forKey: .knowledgeBaseId)
        try container.encodeIfPresent(self.title, forKey: .title)
        try container.encode(self.llmInclusionStatus, forKey: .llmInclusionStatus)
        try container.encode(self.knowledgeBaseLlmInclusionStatus, forKey: .knowledgeBaseLlmInclusionStatus)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
        try container.encode(self.relevantEntities, forKey: .relevantEntities)
        try container.encodeIfPresent(self.url, forKey: .url)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.author, forKey: .author)
        try container.encodeIfPresent(self.processingStatus, forKey: .processingStatus)
        try container.encodeIfPresent(self.content, forKey: .content)
        try container.encodeIfPresent(self.asset, forKey: .asset)
        try container.encode(self.metadata, forKey: .metadata)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case knowledgeDocumentId
        case knowledgeBaseVersionId
        case knowledgeBaseId
        case title
        case llmInclusionStatus
        case knowledgeBaseLlmInclusionStatus
        case createdAt
        case updatedAt
        case createdBy
        case updatedBy
        case relevantEntities
        case url
        case language
        case author
        case processingStatus
        case content
        case asset
        case metadata
    }
}