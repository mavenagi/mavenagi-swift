import Foundation

/// Each version is one entry in the knowledge base's "Version history" in Agent Designer.
public struct KnowledgeBaseVersion: Codable, Hashable, Sendable {
    /// Indicates whether the completed version constitutes a full or partial refresh of the knowledge base. Deleting and updating documents is only supported for partial refreshes.
    public let type: KnowledgeBaseVersionType
    /// The Function versions that build this version. On a version, absent for historical versions and for versions created without them.
    public let functionVersions: KnowledgeBaseFunctionBindings?
    /// The unique ID of the knowledge base version.
    public let versionId: EntityId
    /// The status of the knowledge base version
    public let status: KnowledgeBaseVersionStatus
    /// A user-facing error message that provides more details about a version failure.
    public let errorMessage: String?
    /// The date and time the knowledge base version was created.
    public let createdAt: Date
    /// The date and time the knowledge base version was last updated.
    public let updatedAt: Date
    /// Who started the knowledge base version. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Who last changed the knowledge base version, as `updatedAt` dates it, including Maven's own changes such as marking it superseded by a newer version. Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// The indexing status of the knowledge base version.
    public let indexingState: KnowledgeBaseIndexingProgressState?
    /// Refresh progress most recently reported by the app that owns this knowledge base.
    /// Only populated while the version is in progress - absent once the version has completed.
    public let progress: KnowledgeBaseVersionProgress?
    /// How this version changed the knowledge base. Absent for historical versions and for
    /// versions that did not complete successfully.
    public let documentDeltas: KnowledgeBaseDocumentDeltas?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: KnowledgeBaseVersionType,
        functionVersions: KnowledgeBaseFunctionBindings? = nil,
        versionId: EntityId,
        status: KnowledgeBaseVersionStatus,
        errorMessage: String? = nil,
        createdAt: Date,
        updatedAt: Date,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        indexingState: KnowledgeBaseIndexingProgressState? = nil,
        progress: KnowledgeBaseVersionProgress? = nil,
        documentDeltas: KnowledgeBaseDocumentDeltas? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.functionVersions = functionVersions
        self.versionId = versionId
        self.status = status
        self.errorMessage = errorMessage
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.indexingState = indexingState
        self.progress = progress
        self.documentDeltas = documentDeltas
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decode(KnowledgeBaseVersionType.self, forKey: .type)
        self.functionVersions = try container.decodeIfPresent(KnowledgeBaseFunctionBindings.self, forKey: .functionVersions)
        self.versionId = try container.decode(EntityId.self, forKey: .versionId)
        self.status = try container.decode(KnowledgeBaseVersionStatus.self, forKey: .status)
        self.errorMessage = try container.decodeIfPresent(String.self, forKey: .errorMessage)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.indexingState = try container.decodeIfPresent(KnowledgeBaseIndexingProgressState.self, forKey: .indexingState)
        self.progress = try container.decodeIfPresent(KnowledgeBaseVersionProgress.self, forKey: .progress)
        self.documentDeltas = try container.decodeIfPresent(KnowledgeBaseDocumentDeltas.self, forKey: .documentDeltas)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.type, forKey: .type)
        try container.encodeIfPresent(self.functionVersions, forKey: .functionVersions)
        try container.encode(self.versionId, forKey: .versionId)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.errorMessage, forKey: .errorMessage)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
        try container.encodeIfPresent(self.indexingState, forKey: .indexingState)
        try container.encodeIfPresent(self.progress, forKey: .progress)
        try container.encodeIfPresent(self.documentDeltas, forKey: .documentDeltas)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case functionVersions
        case versionId
        case status
        case errorMessage
        case createdAt
        case updatedAt
        case createdBy
        case updatedBy
        case indexingState
        case progress
        case documentDeltas
    }
}