import Foundation

extension Requests {
    public struct ActionPatchRequest: Codable, Hashable, Sendable {
        /// The App ID of the action to patch. If not provided the ID of the calling app will be used.
        public let appId: String?
        /// Whether the action requires user interaction to execute. An action with a `FILE`
        /// parameter must require it. Only an action bound to a Function, after this request,
        /// takes it; for any other action the request fails with a 400, because the app that
        /// registered the action sets this value again on every install and update.
        public let userInteractionRequired: Bool?
        /// The instructions given to the LLM when determining whether to execute the action. At most 4,096 characters.
        public let instructions: String?
        /// Determines whether the action is sent to the LLM as part of a conversation.
        public let llmInclusionStatus: LlmInclusionStatus?
        /// Deprecated. Superseded by charters, which determine when knowledge bases and actions apply. Has no effect for agents using charters.
        /// 
        /// The ID of the segment that must be matched for the action to be relevant to a conversation.
        /// A null value will remove the segment from the action, it will be available on all conversations.
        public let segmentId: Nullable<EntityId>?
        /// Whether executing this action causes side effects.
        /// A null value clears it back to undeclared.
        public let sideEffects: Nullable<SideEffects>?
        /// The Function version to bind this action to. A null value unbinds it, so the app's
        /// own handler runs it again.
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
        public let functionBinding: Nullable<FunctionVersionBinding>?
        /// The parameters the action collects. A bound action's parameters must match its
        /// Function version's exactly, so moving to a version that declares different
        /// parameters sends them with `functionBinding` in the same request.
        public let userFormParameters: [ActionParameter]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            appId: String? = nil,
            userInteractionRequired: Bool? = nil,
            instructions: String? = nil,
            llmInclusionStatus: LlmInclusionStatus? = nil,
            segmentId: Nullable<EntityId>? = nil,
            sideEffects: Nullable<SideEffects>? = nil,
            functionBinding: Nullable<FunctionVersionBinding>? = nil,
            userFormParameters: [ActionParameter]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.appId = appId
            self.userInteractionRequired = userInteractionRequired
            self.instructions = instructions
            self.llmInclusionStatus = llmInclusionStatus
            self.segmentId = segmentId
            self.sideEffects = sideEffects
            self.functionBinding = functionBinding
            self.userFormParameters = userFormParameters
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
            self.userInteractionRequired = try container.decodeIfPresent(Bool.self, forKey: .userInteractionRequired)
            self.instructions = try container.decodeIfPresent(String.self, forKey: .instructions)
            self.llmInclusionStatus = try container.decodeIfPresent(LlmInclusionStatus.self, forKey: .llmInclusionStatus)
            self.segmentId = try container.decodeNullableIfPresent(EntityId.self, forKey: .segmentId)
            self.sideEffects = try container.decodeNullableIfPresent(SideEffects.self, forKey: .sideEffects)
            self.functionBinding = try container.decodeNullableIfPresent(FunctionVersionBinding.self, forKey: .functionBinding)
            self.userFormParameters = try container.decodeIfPresent([ActionParameter].self, forKey: .userFormParameters)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.appId, forKey: .appId)
            try container.encodeIfPresent(self.userInteractionRequired, forKey: .userInteractionRequired)
            try container.encodeIfPresent(self.instructions, forKey: .instructions)
            try container.encodeIfPresent(self.llmInclusionStatus, forKey: .llmInclusionStatus)
            try container.encodeNullableIfPresent(self.segmentId, forKey: .segmentId)
            try container.encodeNullableIfPresent(self.sideEffects, forKey: .sideEffects)
            try container.encodeNullableIfPresent(self.functionBinding, forKey: .functionBinding)
            try container.encodeIfPresent(self.userFormParameters, forKey: .userFormParameters)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case appId
            case userInteractionRequired
            case instructions
            case llmInclusionStatus
            case segmentId
            case sideEffects
            case functionBinding
            case userFormParameters
        }
    }
}