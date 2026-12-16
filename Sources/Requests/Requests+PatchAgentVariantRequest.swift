import Foundation

extension Requests {
    public struct PatchAgentVariantRequest: Codable, Hashable, Sendable {
        /// A new title for the agent variant. Omit to leave it unchanged. It can't be blank, and it can't be removed.
        public let title: String?
        /// An optional description for the agent variant. Can be set to null to remove.
        public let description: Nullable<String>?
        /// The new status of the agent variant, ACTIVE or INACTIVE. INACTIVE archives the variant ("Archived" in Agent Designer), and ACTIVE unarchives it. A variant with live traffic can't be archived (reason `CANNOT_ARCHIVE_LIVE_VARIANT`), so move its traffic first. DELETED is rejected; use delete instead.
        public let status: AgentVariantStatus?
        /// The App ID of the agent variant field to patch. If not provided, the ID of the calling app will be used.
        public let appId: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            title: String? = nil,
            description: Nullable<String>? = nil,
            status: AgentVariantStatus? = nil,
            appId: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.title = title
            self.description = description
            self.status = status
            self.appId = appId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.title = try container.decodeIfPresent(String.self, forKey: .title)
            self.description = try container.decodeNullableIfPresent(String.self, forKey: .description)
            self.status = try container.decodeIfPresent(AgentVariantStatus.self, forKey: .status)
            self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.title, forKey: .title)
            try container.encodeNullableIfPresent(self.description, forKey: .description)
            try container.encodeIfPresent(self.status, forKey: .status)
            try container.encodeIfPresent(self.appId, forKey: .appId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case title
            case description
            case status
            case appId
        }
    }
}