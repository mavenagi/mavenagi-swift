import Foundation

public struct ActionResponse: Codable, Hashable, Sendable {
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
    /// The capability's display name, shown to whoever manages the agent. A trigger registered
    /// without one is named after the app that registered it and the event it fires on.
    public let name: String
    /// What the capability does. Shown to whoever manages the agent, and for the types the LLM
    /// can choose between, used to decide when the capability applies.
    public let description: String?
    /// When the capability was created.
    public let createdAt: Date
    /// When the capability was last modified.
    public let updatedAt: Date
    /// Whether the agent uses this capability, and whether it still exists.
    public let status: CapabilityStatus
    /// Who created the capability. For an intelligent field, who wrote the version this response reads. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Who last changed the capability, as `updatedAt` dates it. For an intelligent field, who last changed this version. Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// ID that uniquely identifies this action
    public let actionId: EntityId
    /// The Function version this action runs. Absent when the app's own handler runs it.
    public let functionBinding: FunctionVersionBinding?
    /// The instructions given to the LLM when determining whether to execute the action.
    /// This field defaults to the `description` field if not provided. Use the `patch` API to update.
    public let instructions: String?
    /// Deprecated. Superseded by `status`, which says the same thing for every capability type.
    /// 
    /// Determines whether the action is sent to the LLM as part of a conversation.
    /// 
    /// - `ALWAYS`: The action is always available for use in conversations, textual relevance is not considered.
    /// - `WHEN_RELEVANT`: The action is available only in conversations where the action is determined to be relevant to the user's question.
    /// - `NEVER`: The action is not available for use in conversations.
    public let llmInclusionStatus: LlmInclusionStatus
    /// Deprecated. Superseded by charters, which determine when knowledge bases and actions apply. Has no effect for agents using charters.
    /// 
    /// The ID of the segment that must be matched for the action to be relevant to a conversation.
    public let segmentId: EntityId?
    /// No longer populated. This field is always absent and will be removed in a future release.
    public let preconditionExplanation: String?
    /// Deprecated. Superseded by `status`, where a deleted action is `DELETED`.
    /// 
    /// Whether the action has been deleted. Deleted actions will not sent to the LLM nor returned in search results.
    public let deleted: Bool
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        userInteractionRequired: Bool,
        buttonName: String? = nil,
        precondition: Precondition? = nil,
        userFormParameters: [ActionParameter],
        language: String? = nil,
        sideEffects: SideEffects? = nil,
        name: String,
        description: String? = nil,
        createdAt: Date,
        updatedAt: Date,
        status: CapabilityStatus,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        actionId: EntityId,
        functionBinding: FunctionVersionBinding? = nil,
        instructions: String? = nil,
        llmInclusionStatus: LlmInclusionStatus,
        segmentId: EntityId? = nil,
        preconditionExplanation: String? = nil,
        deleted: Bool,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.userInteractionRequired = userInteractionRequired
        self.buttonName = buttonName
        self.precondition = precondition
        self.userFormParameters = userFormParameters
        self.language = language
        self.sideEffects = sideEffects
        self.name = name
        self.description = description
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.status = status
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.actionId = actionId
        self.functionBinding = functionBinding
        self.instructions = instructions
        self.llmInclusionStatus = llmInclusionStatus
        self.segmentId = segmentId
        self.preconditionExplanation = preconditionExplanation
        self.deleted = deleted
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userInteractionRequired = try container.decode(Bool.self, forKey: .userInteractionRequired)
        self.buttonName = try container.decodeIfPresent(String.self, forKey: .buttonName)
        self.precondition = try container.decodeIfPresent(Precondition.self, forKey: .precondition)
        self.userFormParameters = try container.decode([ActionParameter].self, forKey: .userFormParameters)
        self.language = try container.decodeIfPresent(String.self, forKey: .language)
        self.sideEffects = try container.decodeIfPresent(SideEffects.self, forKey: .sideEffects)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.status = try container.decode(CapabilityStatus.self, forKey: .status)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.actionId = try container.decode(EntityId.self, forKey: .actionId)
        self.functionBinding = try container.decodeIfPresent(FunctionVersionBinding.self, forKey: .functionBinding)
        self.instructions = try container.decodeIfPresent(String.self, forKey: .instructions)
        self.llmInclusionStatus = try container.decode(LlmInclusionStatus.self, forKey: .llmInclusionStatus)
        self.segmentId = try container.decodeIfPresent(EntityId.self, forKey: .segmentId)
        self.preconditionExplanation = try container.decodeIfPresent(String.self, forKey: .preconditionExplanation)
        self.deleted = try container.decode(Bool.self, forKey: .deleted)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.userInteractionRequired, forKey: .userInteractionRequired)
        try container.encodeIfPresent(self.buttonName, forKey: .buttonName)
        try container.encodeIfPresent(self.precondition, forKey: .precondition)
        try container.encode(self.userFormParameters, forKey: .userFormParameters)
        try container.encodeIfPresent(self.language, forKey: .language)
        try container.encodeIfPresent(self.sideEffects, forKey: .sideEffects)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
        try container.encode(self.actionId, forKey: .actionId)
        try container.encodeIfPresent(self.functionBinding, forKey: .functionBinding)
        try container.encodeIfPresent(self.instructions, forKey: .instructions)
        try container.encode(self.llmInclusionStatus, forKey: .llmInclusionStatus)
        try container.encodeIfPresent(self.segmentId, forKey: .segmentId)
        try container.encodeIfPresent(self.preconditionExplanation, forKey: .preconditionExplanation)
        try container.encode(self.deleted, forKey: .deleted)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case userInteractionRequired
        case buttonName
        case precondition
        case userFormParameters
        case language
        case sideEffects
        case name
        case description
        case createdAt
        case updatedAt
        case status
        case createdBy
        case updatedBy
        case actionId
        case functionBinding
        case instructions
        case llmInclusionStatus
        case segmentId
        case preconditionExplanation
        case deleted
    }
}