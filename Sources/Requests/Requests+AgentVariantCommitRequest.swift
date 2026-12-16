import Foundation

extension Requests {
    public struct AgentVariantCommitRequest: Codable, Hashable, Sendable {
        /// The reference ID for the new variant, minted by the caller. Must not name an existing variant. Up to 64 characters of a-z, A-Z, 0-9, underscores and dashes, as for createOrUpdate.
        public let newVariantId: EntityIdBase
        /// The source's `workingSetRevision` as last read, from the variant or its working set. If edits were staged since, the request is rejected with reason `STALE_WORKING_SET`. Must be at least 1, since staging an edit advances the revision.
        public let expectedWorkingSetRevision: Int64
        /// The new variant's title. Must not be blank.
        public let title: String
        /// The new variant's description, e.g. release notes. Omit for none.
        public let description: String?
        /// Whether to clear the source's working set. Defaults to true. Set false to commit a clean copy, e.g. for a simulator, while the user keeps editing the source. This adds a variant, so archive the copy when its test is complete.
        public let clearWorkingSet: Bool?
        /// Whether to archive the source in the same transaction, so the new variant replaces it. Defaults to false. Rejected with reason `CANNOT_ARCHIVE_LIVE_VARIANT` if the source has live traffic. Can't be combined with `clearWorkingSet: false` (a 400), since the kept edits would be left on an archived variant.
        public let archiveSource: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            newVariantId: EntityIdBase,
            expectedWorkingSetRevision: Int64,
            title: String,
            description: String? = nil,
            clearWorkingSet: Bool? = nil,
            archiveSource: Bool? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.newVariantId = newVariantId
            self.expectedWorkingSetRevision = expectedWorkingSetRevision
            self.title = title
            self.description = description
            self.clearWorkingSet = clearWorkingSet
            self.archiveSource = archiveSource
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.newVariantId = try container.decode(EntityIdBase.self, forKey: .newVariantId)
            self.expectedWorkingSetRevision = try container.decode(Int64.self, forKey: .expectedWorkingSetRevision)
            self.title = try container.decode(String.self, forKey: .title)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.clearWorkingSet = try container.decodeIfPresent(Bool.self, forKey: .clearWorkingSet)
            self.archiveSource = try container.decodeIfPresent(Bool.self, forKey: .archiveSource)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.newVariantId, forKey: .newVariantId)
            try container.encode(self.expectedWorkingSetRevision, forKey: .expectedWorkingSetRevision)
            try container.encode(self.title, forKey: .title)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encodeIfPresent(self.clearWorkingSet, forKey: .clearWorkingSet)
            try container.encodeIfPresent(self.archiveSource, forKey: .archiveSource)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case newVariantId
            case expectedWorkingSetRevision
            case title
            case description
            case clearWorkingSet
            case archiveSource
        }
    }
}