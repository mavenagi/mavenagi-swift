import Foundation

public enum InboxItem: Codable, Hashable, Sendable {
    case custom(Custom)
    case duplicateDocuments(DuplicateDocuments)
    case missingKnowledge(MissingKnowledge)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .type)
        switch discriminant {
        case "custom":
            self = .custom(try Custom(from: decoder))
        case "duplicateDocuments":
            self = .duplicateDocuments(try DuplicateDocuments(from: decoder))
        case "missingKnowledge":
            self = .missingKnowledge(try MissingKnowledge(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        switch self {
        case .custom(let data):
            try data.encode(to: encoder)
        case .duplicateDocuments(let data):
            try data.encode(to: encoder)
        case .missingKnowledge(let data):
            try data.encode(to: encoder)
        }
    }

    public struct DuplicateDocuments: Codable, Hashable, Sendable {
        public let type: String = "duplicateDocuments"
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
            try container.encode(self.type, forKey: .type)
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
            case type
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

    public struct MissingKnowledge: Codable, Hashable, Sendable {
        public let type: String = "missingKnowledge"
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
        /// Fix associated with the inbox item.
        public let fix: InboxItemFixAddDocument
        /// List of Conversation information objects related to the inbox item.
        public let conversations: [ConversationInformation]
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
            fix: InboxItemFixAddDocument,
            conversations: [ConversationInformation],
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
            self.fix = fix
            self.conversations = conversations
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
            self.fix = try container.decode(InboxItemFixAddDocument.self, forKey: .fix)
            self.conversations = try container.decode([ConversationInformation].self, forKey: .conversations)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.id, forKey: .id)
            try container.encode(self.createdAt, forKey: .createdAt)
            try container.encode(self.updatedAt, forKey: .updatedAt)
            try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
            try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
            try container.encode(self.status, forKey: .status)
            try container.encode(self.severity, forKey: .severity)
            try container.encodeIfPresent(self.tags, forKey: .tags)
            try container.encode(self.fix, forKey: .fix)
            try container.encode(self.conversations, forKey: .conversations)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case id
            case createdAt
            case updatedAt
            case createdBy
            case updatedBy
            case status
            case severity
            case tags
            case fix
            case conversations
        }
    }

    public struct Custom: Codable, Hashable, Sendable {
        public let type: String = "custom"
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
        /// Additional metadata associated with the inbox item.
        public let metadata: [String: String]
        /// Title of the inbox item.
        public let title: String?
        /// Description of the inbox item.
        public let description: String?
        /// An optional URL that can be associated with the inbox item.
        public let externalUrl: String?
        /// An optional assignee for the inbox item.
        public let assignee: ScopedEntity?
        /// An optional list of references to other entities that are related to this inbox item.
        public let references: JSONValue?
        /// The ways to fix the problem. The person picks one. Empty when the item has no fixes.
        public let fixes: [InboxItemInstructionFix]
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
            metadata: [String: String],
            title: String? = nil,
            description: String? = nil,
            externalUrl: String? = nil,
            assignee: ScopedEntity? = nil,
            references: JSONValue? = nil,
            fixes: [InboxItemInstructionFix],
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
            self.metadata = metadata
            self.title = title
            self.description = description
            self.externalUrl = externalUrl
            self.assignee = assignee
            self.references = references
            self.fixes = fixes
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
            self.metadata = try container.decode([String: String].self, forKey: .metadata)
            self.title = try container.decodeIfPresent(String.self, forKey: .title)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.externalUrl = try container.decodeIfPresent(String.self, forKey: .externalUrl)
            self.assignee = try container.decodeIfPresent(ScopedEntity.self, forKey: .assignee)
            self.references = try container.decodeIfPresent(JSONValue.self, forKey: .references)
            self.fixes = try container.decode([InboxItemInstructionFix].self, forKey: .fixes)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.id, forKey: .id)
            try container.encode(self.createdAt, forKey: .createdAt)
            try container.encode(self.updatedAt, forKey: .updatedAt)
            try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
            try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
            try container.encode(self.status, forKey: .status)
            try container.encode(self.severity, forKey: .severity)
            try container.encodeIfPresent(self.tags, forKey: .tags)
            try container.encode(self.metadata, forKey: .metadata)
            try container.encodeIfPresent(self.title, forKey: .title)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encodeIfPresent(self.externalUrl, forKey: .externalUrl)
            try container.encodeIfPresent(self.assignee, forKey: .assignee)
            try container.encodeIfPresent(self.references, forKey: .references)
            try container.encode(self.fixes, forKey: .fixes)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case id
            case createdAt
            case updatedAt
            case createdBy
            case updatedBy
            case status
            case severity
            case tags
            case metadata
            case title
            case description
            case externalUrl
            case assignee
            case references
            case fixes
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}