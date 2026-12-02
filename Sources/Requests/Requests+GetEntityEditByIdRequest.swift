import Foundation

extension Requests {
    public struct GetEntityEditByIdRequest: Codable, Hashable, Sendable {
        /// The App ID of the agent variant. If not provided, the ID of the calling app will be used.
        public let appId: String?
        /// The entity whose staged edit to get.
        public let entityId: EntityIdWithoutAgent
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            appId: String? = nil,
            entityId: EntityIdWithoutAgent,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.appId = appId
            self.entityId = entityId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
            self.entityId = try container.decode(EntityIdWithoutAgent.self, forKey: .entityId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.appId, forKey: .appId)
            try container.encode(self.entityId, forKey: .entityId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case appId
            case entityId
        }
    }
}