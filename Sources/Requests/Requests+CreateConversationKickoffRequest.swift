import Foundation

extension Requests {
    public struct CreateConversationKickoffRequest: Codable, Hashable, Sendable {
        /// ID that uniquely identifies this Conversation Kickoff. Must be unique within the
        /// calling app.
        public let kickoffId: EntityIdBase
        /// The kickoff's display name, shown to whoever manages the agent.
        public let name: String
        /// What the kickoff does, shown to whoever manages the agent.
        public let description: String?
        /// The Function version to bind this kickoff to. A bound kickoff runs exactly this
        /// version. Omitting it keeps the kickoff's existing binding.
        /// 
        /// Bind a Function only to a kickoff that your own app created, for example through Agent
        /// Designer or the Maven MCP server. An installed app registers its kickoffs again on every
        /// install and update, which replaces what it set, so a kickoff it owns can stop matching the
        /// Function. To run new code in place of such a kickoff, create a new kickoff owned by your app
        /// and bind that. The Function itself can belong to any app.
        public let functionBinding: FunctionVersionBinding?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            kickoffId: EntityIdBase,
            name: String,
            description: String? = nil,
            functionBinding: FunctionVersionBinding? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.kickoffId = kickoffId
            self.name = name
            self.description = description
            self.functionBinding = functionBinding
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.kickoffId = try container.decode(EntityIdBase.self, forKey: .kickoffId)
            self.name = try container.decode(String.self, forKey: .name)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.functionBinding = try container.decodeIfPresent(FunctionVersionBinding.self, forKey: .functionBinding)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.kickoffId, forKey: .kickoffId)
            try container.encode(self.name, forKey: .name)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encodeIfPresent(self.functionBinding, forKey: .functionBinding)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case kickoffId
            case name
            case description
            case functionBinding
        }
    }
}