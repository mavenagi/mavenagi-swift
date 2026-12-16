import Foundation

public struct ActionRequest: Codable, Hashable, Sendable {
    /// The name of the action. This is displayed to the end user as part of forms when user interaction is required. It is also used to help Maven decide if the action is relevant to a conversation.
    public let name: String
    /// The description of the action. Must be no more than 4096 characters. This helps Maven decide if the action is relevant to a conversation and is not displayed directly to the end user. Descriptions are used by the LLM.
    public let description: String
    /// Whether the action requires user interaction to execute. If false, and all of the required action parameters are known, the LLM may call the action automatically. If true, an conversations ask call will return a BotActionFormResponse which must be submitted by an API caller. API callers must display a button with the buttonName label to confirm the user's intent. Shown in Agent Designer as "User Confirmation".
    public let userInteractionRequired: Bool
    /// When user interaction is required, the name of the button that is shown to the end user to confirm execution of the action. Defaults to "Submit" if not supplied.
    public let buttonName: String?
    /// Deprecated. Superseded by charters, which determine when knowledge bases and actions apply. Has no effect for agents using charters.
    /// 
    /// The preconditions that must be met for an action to be relevant to a conversation.
    public let precondition: Precondition?
    /// The parameters that the action uses as input. An action will only be executed when all of the required parameters are provided. During execution, actions all have access to the full Conversation and User objects. Parameter values may be inferred from the user's conversation by the LLM.
    public let userFormParameters: [ActionParameter]
    /// The ISO 639-1 code for the language used in all fields of this action. Will be derived using the description's text if not specified.
    public let language: String?
    /// Whether executing this action causes side effects. Absent means the action has never
    /// declared either way.
    /// 
    /// This value is informational only. It does not yet affect action execution.
    public let sideEffects: SideEffects?
    /// ID that uniquely identifies this action
    public let actionId: EntityIdBase
    /// The Function version to bind this action to. A bound action runs exactly this version.
    /// Omitting it keeps the action's existing binding.
    /// 
    /// Bind a Function only to a action that your own app created, for example through Agent
    /// Designer or the Maven MCP server. An installed app registers its actions again on every
    /// install and update, which replaces what it set, so a action it owns can stop matching the
    /// Function. To run new code in place of such a action, create a new action owned by your app
    /// and bind that. The Function itself can belong to any app.
    /// 
    /// Binding doesn't make the agent use the action. In an agent whose `migrations.charterMode`
    /// is true, the default for agents created through `agents.create`, it runs only once a live
    /// Charter lists it in `references.actionIds`, like any action.
    public let functionBinding: FunctionVersionBinding?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String,
        description: String,
        userInteractionRequired: Bool,
        buttonName: String? = nil,
        precondition: Precondition? = nil,
        userFormParameters: [ActionParameter],
        language: String? = nil,
        sideEffects: SideEffects? = nil,
        actionId: EntityIdBase,
        functionBinding: FunctionVersionBinding? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.description = description
        self.userInteractionRequired = userInteractionRequired
        self.buttonName = buttonName
        self.precondition = precondition
        self.userFormParameters = userFormParameters
        self.language = language
        self.sideEffects = sideEffects
        self.actionId = actionId
        self.functionBinding = functionBinding
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decode(String.self, forKey: .description)
        self.userInteractionRequired = try container.decode(Bool.self, forKey: .userInteractionRequired)
        self.buttonName = try container.decodeIfPresent(String.self, forKey: .buttonName)
        self.precondition = try container.decodeIfPresent(Precondition.self, forKey: .precondition)
        self.userFormParameters = try container.decode([ActionParameter].self, forKey: .userFormParameters)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.sideEffects = try container.decodeIfPresent(SideEffects.self, forKey: .sideEffects)
        self.actionId = try container.decode(EntityIdBase.self, forKey: .actionId)
        self.functionBinding = try container.decodeIfPresent(FunctionVersionBinding.self, forKey: .functionBinding)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.userInteractionRequired, forKey: .userInteractionRequired)
        try container.encodeIfPresent(self.buttonName, forKey: .buttonName)
        try container.encodeIfPresent(self.precondition, forKey: .precondition)
        try container.encode(self.userFormParameters, forKey: .userFormParameters)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.sideEffects, forKey: .sideEffects)
        try container.encode(self.actionId, forKey: .actionId)
        try container.encodeIfPresent(self.functionBinding, forKey: .functionBinding)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case description
        case userInteractionRequired
        case buttonName
        case precondition
        case userFormParameters
        case language
        case sideEffects
        case actionId
        case functionBinding
    }
}