import Foundation

extension Requests {
    public struct VersionedAgentSettingsPatchRequest: Codable, Hashable, Sendable {
        /// The agent variant to stage the settings in.
        public let variantId: EntityIdWithoutAgent?
        /// Text shown to end users when the system encounters an error while generating a bot response message.
        public let systemFallbackMessage: Nullable<String>?
        /// Instructions to an LLM that writes the reply when the user's message is blocked for harmful content (hate, self-harm, sexual or violence). The LLM sees only these instructions and the blocked message, not the agent's charters, knowledge or earlier messages. To send fixed wording, say so in the instructions, for example `Always reply with exactly: "…"`.
        /// 
        /// A message flagged as a prompt attack always gets the default reply, even when it was also flagged for harmful content. So does every blocked message while this is not set.
        public let contentSafetyViolationResponsePromptText: Nullable<String>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            variantId: EntityIdWithoutAgent? = nil,
            systemFallbackMessage: Nullable<String>? = nil,
            contentSafetyViolationResponsePromptText: Nullable<String>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.variantId = variantId
            self.systemFallbackMessage = systemFallbackMessage
            self.contentSafetyViolationResponsePromptText = contentSafetyViolationResponsePromptText
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.variantId = try container.decodeIfPresent(EntityIdWithoutAgent.self, forKey: .variantId)
            self.systemFallbackMessage = try container.decodeNullableIfPresent(String.self, forKey: .systemFallbackMessage)
            self.contentSafetyViolationResponsePromptText = try container.decodeNullableIfPresent(String.self, forKey: .contentSafetyViolationResponsePromptText)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.variantId, forKey: .variantId)
            try container.encodeNullableIfPresent(self.systemFallbackMessage, forKey: .systemFallbackMessage)
            try container.encodeNullableIfPresent(self.contentSafetyViolationResponsePromptText, forKey: .contentSafetyViolationResponsePromptText)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case variantId
            case systemFallbackMessage
            case contentSafetyViolationResponsePromptText
        }
    }
}