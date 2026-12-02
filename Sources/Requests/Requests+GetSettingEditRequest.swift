import Foundation

extension Requests {
    public struct GetSettingEditRequest: Codable, Hashable, Sendable {
        /// The App ID of the agent variant. If not provided, the ID of the calling app will be used.
        public let appId: String?
        /// The setting whose staged edit to get.
        public let setting: AgentSettingName
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            appId: String? = nil,
            setting: AgentSettingName,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.appId = appId
            self.setting = setting
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
            self.setting = try container.decode(AgentSettingName.self, forKey: .setting)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.appId, forKey: .appId)
            try container.encode(self.setting, forKey: .setting)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case appId
            case setting
        }
    }
}