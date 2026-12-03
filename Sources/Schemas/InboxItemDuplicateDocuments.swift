import Foundation

public struct InboxItemDuplicateDocuments: Codable, Hashable, Sendable {
    /// Unique identifier for the inbox item.
    public let id: EntityId
    /// Timestamp when the inbox item was created.
    public let createdAt: Date
    /// Timestamp when the inbox item was last updated.
    public let updatedAt: Date
    /// Who raised the inbox item. Maven raises missing-knowledge and duplicate-document items in
    /// the background, so they read "Maven AGI" with no `actingAppId`. A custom item names the
    /// app that created it, or the person it acted for. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Who last changed the inbox item, as `updatedAt` dates it, such as by changing its status.
    /// "Maven AGI" when Maven last changed it in the background. An item that changes because a
    /// fix was applied to another item names whoever applied that fix. Absent when no one was
    /// recorded.
    public let updatedBy: ChangeAuthor?
    /// Status of the inbox item.
    public let status: InboxItemStatus
    /// Severity of the inbox item.
    public let severity: InboxItemSeverity
    /// A set of tags associated with the inbox item that are used for filtering.
    public let tags: JSONValue?
    /// The fix recommended for being applied
    public let recommendedFixes: [InboxItemFixDeactivateDocument]
    /// List of fixes associated with the inbox item.
    public let otherFixes: [InboxItemFixDeactivateDocument]
    /// Information about the source document associated with the inbox item. Shown in Agent Designer as "Reference Document".
    public let sourceDocument: DocumentInformation
    /// List of Document information objects related to the inbox item.
    public let documents: [DocumentInformation]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: EntityId,
        createdAt: Date,
        updatedAt: Date,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        status: InboxItemStatus,
        severity: InboxItemSeverity,
        tags: JSONValue? = nil,
        recommendedFixes: [InboxItemFixDeactivateDocument],
        otherFixes: [InboxItemFixDeactivateDocument],
        sourceDocument: DocumentInformation,
        documents: [DocumentInformation],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.status = status
        self.severity = severity
        self.tags = tags
        self.recommendedFixes = recommendedFixes
        self.otherFixes = otherFixes
        self.sourceDocument = sourceDocument
        self.documents = documents
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(EntityId.self, forKey: .id)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.status = try container.decode(InboxItemStatus.self, forKey: .status)
        self.severity = try container.decode(InboxItemSeverity.self, forKey: .severity)
        self.tags = try container.decodeIfPresent(JSONValue.self, forKey: .tags)
        self.recommendedFixes = try container.decode([InboxItemFixDeactivateDocument].self, forKey: .recommendedFixes)
        self.otherFixes = try container.decode([InboxItemFixDeactivateDocument].self, forKey: .otherFixes)
        self.sourceDocument = try container.decode(DocumentInformation.self, forKey: .sourceDocument)
        self.documents = try container.decode([DocumentInformation].self, forKey: .documents)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.severity, forKey: .severity)
        try container.encodeIfPresent(self.tags, forKey: .tags)
        try container.encode(self.recommendedFixes, forKey: .recommendedFixes)
        try container.encode(self.otherFixes, forKey: .otherFixes)
        try container.encode(self.sourceDocument, forKey: .sourceDocument)
        try container.encode(self.documents, forKey: .documents)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case createdAt
        case updatedAt
        case createdBy
        case updatedBy
        case status
        case severity
        case tags
        case recommendedFixes
        case otherFixes
        case sourceDocument
        case documents
    }
}