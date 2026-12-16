import Foundation

extension Requests {
    public struct ScenarioSuitePatchRequest: Codable, Hashable, Sendable {
        /// The App ID of the suite to patch. If not provided, the ID of the calling app will be used.
        public let appId: String?
        /// The suite's display name.
        public let name: String?
        /// What the suite covers, at most 4,096 characters. Set to null to clear it.
        public let description: Nullable<String>?
        /// How each conversation the suite's scenarios run in is set up, at most 64 KB as
        /// JSON with at most 16 metadata keys. Replaces the stored setup outright; this is
        /// not a merge. Set to null to clear it.
        /// 
        /// Without `actionMocks` or `defaultActionBehavior`, each action the agent runs
        /// calls its app, which may change real systems, such as issuing a refund. To stop
        /// that, give each action that writes an `actionMocks` entry with a
        /// `fixedResponse`, or set `defaultActionBehavior` to a `fixedResponse`.
        public let conversationSetup: Nullable<ScenarioConversationSetup>?
        /// The app users each conversation's user starts with, at most one per app and at
        /// most 64 KB as JSON. Replaces the stored list outright; this is not a merge. Set
        /// to null to clear it. A scenario that sets its own `userSetup` runs with that
        /// instead.
        public let userSetup: Nullable<[ScenarioAppUserSetup]>?
        /// The owning app's settings for the suite, at most 64 KB as JSON. Replaces the
        /// stored data outright; this is not a merge. `data` is defined by the owning app,
        /// and the platform stores it as given.
        /// Every app that can read the agent can read `data`, so don't store credentials,
        /// tokens or other secrets in it.
        public let data: [String: JSONValue]?
        /// The suite's status. `DELETED` can't be set here; use the delete endpoint.
        public let status: ScenarioStatus?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            appId: String? = nil,
            name: String? = nil,
            description: Nullable<String>? = nil,
            conversationSetup: Nullable<ScenarioConversationSetup>? = nil,
            userSetup: Nullable<[ScenarioAppUserSetup]>? = nil,
            data: [String: JSONValue]? = nil,
            status: ScenarioStatus? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.appId = appId
            self.name = name
            self.description = description
            self.conversationSetup = conversationSetup
            self.userSetup = userSetup
            self.data = data
            self.status = status
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.description = try container.decodeNullableIfPresent(String.self, forKey: .description)
            self.conversationSetup = try container.decodeNullableIfPresent(ScenarioConversationSetup.self, forKey: .conversationSetup)
            self.userSetup = try container.decodeNullableIfPresent([ScenarioAppUserSetup].self, forKey: .userSetup)
            self.data = try container.decodeIfPresent([String: JSONValue].self, forKey: .data)
            self.status = try container.decodeIfPresent(ScenarioStatus.self, forKey: .status)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.appId, forKey: .appId)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encodeNullableIfPresent(self.description, forKey: .description)
            try container.encodeNullableIfPresent(self.conversationSetup, forKey: .conversationSetup)
            try container.encodeNullableIfPresent(self.userSetup, forKey: .userSetup)
            try container.encodeIfPresent(self.data, forKey: .data)
            try container.encodeIfPresent(self.status, forKey: .status)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case appId
            case name
            case description
            case conversationSetup
            case userSetup
            case data
            case status
        }
    }
}