import Foundation

extension Requests {
    public struct ScenarioPatchRequest: Codable, Hashable, Sendable {
        /// The App ID of the scenario to patch. If not provided, the ID of the calling app will be used.
        public let appId: String?
        /// The scenario's display name.
        public let name: String?
        /// What the scenario tests, at most 4,096 characters. Set to null to clear it.
        public let description: Nullable<String>?
        /// How the user behaves in the scenario's conversation, at most 65,536 characters.
        /// Set to null to clear it. On a scenario owned by `agent-designer` whose `data` has
        /// `questions`, it is copied from them, and setting it returns 400.
        public let behavior: Nullable<String>?
        /// What the conversation should achieve, which the scenario's result is judged
        /// against, at most 65,536 characters. Set to null to clear it. On a scenario owned
        /// by `agent-designer` whose `data` has `questions`, it is copied from them, and
        /// setting it returns 400.
        public let expectedOutcome: Nullable<String>?
        /// The owning app's setup for the scenario, at most 64 KB as JSON. Replaces the
        /// stored data outright; this is not a merge. `data` is defined by the owning app.
        /// The platform stores it as given; it validates and uses it only for scenarios
        /// owned by `agent-designer`, which api-server runs itself. On those, only the
        /// `agent-designer` app can set `data`, and a scenario with a `behavior` or
        /// `expectedOutcome` can't be given `questions`; either returns 400.
        /// Every app that can read the agent can read `data`, so don't store credentials,
        /// tokens or other secrets in it.
        public let data: [String: JSONValue]?
        /// The suites this scenario is in, replacing its current ones. Each must already
        /// exist on the agent and not be deleted. At most 50.
        public let suiteIds: [EntityIdWithoutAgent]?
        /// The scenario's status. `DELETED` can't be set here; use the delete endpoint. An
        /// `ACTIVE` scenario must have a `behavior`, so activating one without it, or clearing
        /// it on an active one, returns 400. `expectedOutcome` is optional. A scenario owned by
        /// `agent-designer` whose `data` has `questions` gets its behavior from them.
        public let status: ScenarioStatus?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            appId: String? = nil,
            name: String? = nil,
            description: Nullable<String>? = nil,
            behavior: Nullable<String>? = nil,
            expectedOutcome: Nullable<String>? = nil,
            data: [String: JSONValue]? = nil,
            suiteIds: [EntityIdWithoutAgent]? = nil,
            status: ScenarioStatus? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.appId = appId
            self.name = name
            self.description = description
            self.behavior = behavior
            self.expectedOutcome = expectedOutcome
            self.data = data
            self.suiteIds = suiteIds
            self.status = status
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.description = try container.decodeNullableIfPresent(String.self, forKey: .description)
            self.behavior = try container.decodeNullableIfPresent(String.self, forKey: .behavior)
            self.expectedOutcome = try container.decodeNullableIfPresent(String.self, forKey: .expectedOutcome)
            self.data = try container.decodeIfPresent([String: JSONValue].self, forKey: .data)
            self.suiteIds = try container.decodeIfPresent([EntityIdWithoutAgent].self, forKey: .suiteIds)
            self.status = try container.decodeIfPresent(ScenarioStatus.self, forKey: .status)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.appId, forKey: .appId)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encodeNullableIfPresent(self.description, forKey: .description)
            try container.encodeNullableIfPresent(self.behavior, forKey: .behavior)
            try container.encodeNullableIfPresent(self.expectedOutcome, forKey: .expectedOutcome)
            try container.encodeIfPresent(self.data, forKey: .data)
            try container.encodeIfPresent(self.suiteIds, forKey: .suiteIds)
            try container.encodeIfPresent(self.status, forKey: .status)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case appId
            case name
            case description
            case behavior
            case expectedOutcome
            case data
            case suiteIds
            case status
        }
    }
}