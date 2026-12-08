import Foundation

extension Requests {
    public struct PatchConversationKickoffRequest: Codable, Hashable, Sendable {
        /// The App ID of the kickoff to patch. If not provided the ID of the calling app will be used.
        public let appId: String?
        /// The Function version to bind this kickoff to. A null value unbinds it, so the app's
        /// own handler runs it again.
        /// 
        /// Bind a Function only to a kickoff that your own app created, for example through Agent
        /// Designer or the Maven MCP server. An installed app registers its kickoffs again on every
        /// install and update, which replaces what it set, so a kickoff it owns can stop matching the
        /// Function. To run new code in place of such a kickoff, create a new kickoff owned by your app
        /// and bind that. The Function itself can belong to any app.
        public let functionBinding: Nullable<FunctionVersionBinding>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            appId: String? = nil,
            functionBinding: Nullable<FunctionVersionBinding>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.appId = appId
            self.functionBinding = functionBinding
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
            self.functionBinding = try container.decodeNullableIfPresent(FunctionVersionBinding.self, forKey: .functionBinding)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.appId, forKey: .appId)
            try container.encodeNullableIfPresent(self.functionBinding, forKey: .functionBinding)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case appId
            case functionBinding
        }
    }
}