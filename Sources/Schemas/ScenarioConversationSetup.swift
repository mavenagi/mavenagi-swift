import Foundation

/// How each conversation a suite's scenarios run in starts: the tags, metadata and response
/// config a conversation is created with, and how the simulation evaluates charters and
/// handles the agent's actions.
public struct ScenarioConversationSetup: Codable, Hashable, Sendable {
    /// Optional configurations for responses to this conversation
    public let responseConfig: ResponseConfig?
    /// The tags of the conversation. Used for filtering in Agent Designer.
    public let tags: JSONValue?
    /// Set of 16 key-value pairs that can be attached to an object. This can be useful for storing
    /// additional information about the object in a structured format, and querying for objects
    /// via API or the dashboard.
    /// 
    /// Keys are strings with a maximum length of 500 characters. Values are strings with a maximum
    /// length of 512 characters.
    /// 
    /// The metadata of the conversation supplied by the app which created the conversation.
    public let metadata: [String: String]?
    /// When true, the simulation evaluates the agent's charters even if charter evaluation is
    /// turned off for the agent. When absent or false, the simulation follows the agent's own
    /// charter evaluation setting, like any other conversation. While charters are evaluated,
    /// `additionalPromptText` has no effect. A conversation that already exists keeps the value
    /// it was created with.
    public let evaluateWithCharters: Bool?
    /// What the platform does when the agent executes each action during this simulation. At
    /// most one entry per action; a request that names an action twice is rejected. An action
    /// with no entry follows `defaultActionBehavior`. A conversation that already exists keeps
    /// the mocks and default it was created with.
    public let actionMocks: [SimulationActionMock]?
    /// What the platform does when the agent executes an action that has no `actionMocks`
    /// entry. When absent, the action's app is called as usual. A `fixedResponse` here keeps the
    /// simulation from calling any action's app that `actionMocks` doesn't name with `callApp`;
    /// its templates are rendered over the parameters of whichever action was called.
    public let defaultActionBehavior: SimulationActionBehavior?
    /// Whether the suite's scenarios run as voice or text conversations. `TEXT` when not set.
    /// 
    /// In a suite with `appId` `magi`, `VOICE` makes the simulated user call the agent with
    /// `connectVoice` and speak each message. With `TEXT`, the user types each message.
    /// 
    /// A scenario with its own `conversationSetup` uses that setup's `conversationMode`, not
    /// the suite's.
    public let conversationMode: ConversationMode?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        responseConfig: ResponseConfig? = nil,
        tags: JSONValue? = nil,
        metadata: [String: String]? = nil,
        evaluateWithCharters: Bool? = nil,
        actionMocks: [SimulationActionMock]? = nil,
        defaultActionBehavior: SimulationActionBehavior? = nil,
        conversationMode: ConversationMode? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.responseConfig = responseConfig
        self.tags = tags
        self.metadata = metadata
        self.evaluateWithCharters = evaluateWithCharters
        self.actionMocks = actionMocks
        self.defaultActionBehavior = defaultActionBehavior
        self.conversationMode = conversationMode
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.responseConfig = try container.decodeIfPresent(ResponseConfig.self, forKey: .responseConfig)
        self.tags = try container.decodeIfPresent(JSONValue.self, forKey: .tags)
        self.metadata = try container.decodeIfPresent([String: String].self, forKey: .metadata)
        self.evaluateWithCharters = try container.decodeIfPresent(Bool.self, forKey: .evaluateWithCharters)
        self.actionMocks = try container.decodeIfPresent([SimulationActionMock].self, forKey: .actionMocks)
        self.defaultActionBehavior = try container.decodeIfPresent(SimulationActionBehavior.self, forKey: .defaultActionBehavior)
        self.conversationMode = try container.decodeIfPresent(ConversationMode.self, forKey: .conversationMode)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.responseConfig, forKey: .responseConfig)
        try container.encodeIfPresent(self.tags, forKey: .tags)
        try container.encodeIfPresent(self.metadata, forKey: .metadata)
        try container.encodeIfPresent(self.evaluateWithCharters, forKey: .evaluateWithCharters)
        try container.encodeIfPresent(self.actionMocks, forKey: .actionMocks)
        try container.encodeIfPresent(self.defaultActionBehavior, forKey: .defaultActionBehavior)
        try container.encodeIfPresent(self.conversationMode, forKey: .conversationMode)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case responseConfig
        case tags
        case metadata
        case evaluateWithCharters
        case actionMocks
        case defaultActionBehavior
        case conversationMode
    }
}