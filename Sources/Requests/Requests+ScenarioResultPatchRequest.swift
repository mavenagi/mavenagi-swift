import Foundation

extension Requests {
    public struct ScenarioResultPatchRequest: Codable, Hashable, Sendable {
        /// The result's new status. `RUNNING`, `PASSED`, `FAILED` or `ERROR`.
        public let status: ScenarioResultStatus?
        /// The calling app's conversations that it runs the scenario in, on the agent under
        /// test, at most 50. Replaces the result's `conversationIds`.
        public let conversationIds: [EntityIdBase]?
        /// Why the scenario passed or failed, or what went wrong for `ERROR`. Replaces the
        /// result's `reason`.
        public let reason: String?
        /// Anything else the app reports that has no field of its own, at most 64 KB as JSON.
        /// Replaces the result's `data`.
        public let data: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            status: ScenarioResultStatus? = nil,
            conversationIds: [EntityIdBase]? = nil,
            reason: String? = nil,
            data: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.status = status
            self.conversationIds = conversationIds
            self.reason = reason
            self.data = data
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.status = try container.decodeIfPresent(ScenarioResultStatus.self, forKey: .status)
            self.conversationIds = try container.decodeIfPresent([EntityIdBase].self, forKey: .conversationIds)
            self.reason = try container.decodeIfPresent(String.self, forKey: .reason)
            self.data = try container.decodeIfPresent([String: JSONValue].self, forKey: .data)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.status, forKey: .status)
            try container.encodeIfPresent(self.conversationIds, forKey: .conversationIds)
            try container.encodeIfPresent(self.reason, forKey: .reason)
            try container.encodeIfPresent(self.data, forKey: .data)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case status
            case conversationIds
            case reason
            case data
        }
    }
}