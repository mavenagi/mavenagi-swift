import Foundation

/// One of an agent's capabilities, of whichever kind. Each variant is the very type that
/// capability's own API returns, so nothing is redefined here.
/// 
/// The discriminant is `capabilityType` rather than `type` because an event trigger already has
/// a `type` of its own. Naming it apart is what lets each variant keep its own fields unchanged.
public enum CapabilityResponse: Codable, Hashable, Sendable {
    case action(Action)
    case conversationKickoff(ConversationKickoff)
    case intelligentField(IntelligentField)
    case trigger(Trigger)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .capabilityType)
        switch discriminant {
        case "ACTION":
            self = .action(try Action(from: decoder))
        case "CONVERSATION_KICKOFF":
            self = .conversationKickoff(try ConversationKickoff(from: decoder))
        case "INTELLIGENT_FIELD":
            self = .intelligentField(try IntelligentField(from: decoder))
        case "TRIGGER":
            self = .trigger(try Trigger(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        switch self {
        case .action(let data):
            try data.encode(to: encoder)
        case .conversationKickoff(let data):
            try data.encode(to: encoder)
        case .intelligentField(let data):
            try data.encode(to: encoder)
        case .trigger(let data):
            try data.encode(to: encoder)
        }
    }

    public struct Action: Codable, Hashable, Sendable {
        public let capabilityType: String = "ACTION"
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
            try container.encode(self.capabilityType, forKey: .capabilityType)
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
            case capabilityType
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

    public struct Trigger: Codable, Hashable, Sendable {
        public let capabilityType: String = "TRIGGER"
        /// The type of event trigger this app wishes to handle.
        /// 
        /// Conversation triggers fire when a conversation is created, after each additional message, and upon deletion events.
        /// There is a small delay before trigger execution to allow time for conversation analysis to complete.
        /// 
        /// Events are immutable, so an event trigger fires immediately after the event is created.
        /// 
        /// Inbox triggers fire when an inbox item is created or updated.
        public let type: EventTriggerType
        /// Narrows which events fire this trigger. Without one the trigger fires for every event on
        /// the agent. Re-registering writes whatever condition the request carries, so omitting it
        /// removes one; PATCH changes or removes a condition without re-registering.
        /// 
        /// Only allowed on `EVENT_CREATED`; the other trigger types reject it.
        /// 
        /// Shown in Agent Designer as "When".
        public let condition: EventCondition?
        /// Fires the trigger on a timer instead of on events. A scheduled trigger rejects
        /// `condition` and `wait`, since the schedule decides when it fires. Each fire saves a
        /// `TRIGGER_SCHEDULE_FIRED` system event referencing this trigger, and the trigger receives
        /// that event.
        /// 
        /// Only allowed on `EVENT_CREATED`.
        public let schedule: TriggerSchedule?
        /// Fires the trigger some time after a matching event instead of immediately. Only allowed
        /// on `EVENT_CREATED`, and a scheduled trigger rejects it.
        public let wait: TriggerWait?
        /// Caps how often the trigger is delivered. Deliveries over the limit are dropped, not
        /// queued or delayed, and each one is recorded as a `SUPPRESSED` trigger execution.
        /// 
        /// Only allowed on `EVENT_CREATED`.
        public let rateLimit: TriggerRateLimit?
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
        /// ID that uniquely identifies this event trigger
        public let triggerId: EntityId
        /// Deprecated. Superseded by `status`, which says the same thing for every capability type.
        /// 
        /// Whether this trigger will be called by Maven.
        public let enabled: Bool
        /// The Function version this trigger runs. Absent when the app's own handler runs it.
        public let functionBinding: FunctionVersionBinding?
        /// When a scheduled trigger is next due, approximately. Absent for event triggers, for a
        /// disabled or uninstalled trigger, and for a schedule that has ended (past `endAt`, or
        /// after `maxFires` fires). While the agent is archived, a scheduled trigger does not fire:
        /// `nextFireAt` is cleared when it comes due, and unarchiving the agent sets it to the next
        /// slot.
        public let nextFireAt: Date?
        /// Whether this trigger's `schedule`, `wait` or `rateLimit` is in effect. Absent when the
        /// trigger has none of them. False means timing is off for the agent, so the trigger is not
        /// delivered at all until timing is turned on or its timing fields are cleared.
        public let timingActive: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            type: EventTriggerType,
            condition: EventCondition? = nil,
            schedule: TriggerSchedule? = nil,
            wait: TriggerWait? = nil,
            rateLimit: TriggerRateLimit? = nil,
            name: String,
            description: String? = nil,
            createdAt: Date,
            updatedAt: Date,
            status: CapabilityStatus,
            createdBy: ChangeAuthor? = nil,
            updatedBy: ChangeAuthor? = nil,
            triggerId: EntityId,
            enabled: Bool,
            functionBinding: FunctionVersionBinding? = nil,
            nextFireAt: Date? = nil,
            timingActive: Bool? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.type = type
            self.condition = condition
            self.schedule = schedule
            self.wait = wait
            self.rateLimit = rateLimit
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.status = status
            self.createdBy = createdBy
            self.updatedBy = updatedBy
            self.triggerId = triggerId
            self.enabled = enabled
            self.functionBinding = functionBinding
            self.nextFireAt = nextFireAt
            self.timingActive = timingActive
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.type = try container.decode(EventTriggerType.self, forKey: .type)
            self.condition = try container.decodeIfPresent(EventCondition.self, forKey: .condition)
            self.schedule = try container.decodeIfPresent(TriggerSchedule.self, forKey: .schedule)
            self.wait = try container.decodeIfPresent(TriggerWait.self, forKey: .wait)
            self.rateLimit = try container.decodeIfPresent(TriggerRateLimit.self, forKey: .rateLimit)
            self.name = try container.decode(String.self, forKey: .name)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.createdAt = try container.decode(Date.self, forKey: .createdAt)
            self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
            self.status = try container.decode(CapabilityStatus.self, forKey: .status)
            self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
            self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
            self.triggerId = try container.decode(EntityId.self, forKey: .triggerId)
            self.enabled = try container.decode(Bool.self, forKey: .enabled)
            self.functionBinding = try container.decodeIfPresent(FunctionVersionBinding.self, forKey: .functionBinding)
            self.nextFireAt = try container.decodeIfPresent(Date.self, forKey: .nextFireAt)
            self.timingActive = try container.decodeIfPresent(Bool.self, forKey: .timingActive)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.capabilityType, forKey: .capabilityType)
            try container.encode(self.type, forKey: .type)
            try container.encodeIfPresent(self.condition, forKey: .condition)
            try container.encodeIfPresent(self.schedule, forKey: .schedule)
            try container.encodeIfPresent(self.wait, forKey: .wait)
            try container.encodeIfPresent(self.rateLimit, forKey: .rateLimit)
            try container.encode(self.name, forKey: .name)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encode(self.createdAt, forKey: .createdAt)
            try container.encode(self.updatedAt, forKey: .updatedAt)
            try container.encode(self.status, forKey: .status)
            try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
            try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
            try container.encode(self.triggerId, forKey: .triggerId)
            try container.encode(self.enabled, forKey: .enabled)
            try container.encodeIfPresent(self.functionBinding, forKey: .functionBinding)
            try container.encodeIfPresent(self.nextFireAt, forKey: .nextFireAt)
            try container.encodeIfPresent(self.timingActive, forKey: .timingActive)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case capabilityType
            case type
            case condition
            case schedule
            case wait
            case rateLimit
            case name
            case description
            case createdAt
            case updatedAt
            case status
            case createdBy
            case updatedBy
            case triggerId
            case enabled
            case functionBinding
            case nextFireAt
            case timingActive
        }
    }

    public struct IntelligentField: Codable, Hashable, Sendable {
        public let capabilityType: String = "INTELLIGENT_FIELD"
        /// Target entity type for evaluation. CONVERSATION is supported, and AGENT_USER is supported for agents with user-level intelligent fields enabled. The backend will return an error for other types. Only a `CONVERSATION` field can be used in a charter or segment precondition. An `AGENT_USER` field has no value on a conversation, so a precondition that names one is rejected. Shown in Agent Designer as "Target", with `CONVERSATION` as "On conversations" and `AGENT_USER` as "On users".
        public let entityType: EntityType
        /// On a request, the agent variant to stage the write in. On a response, the variant the request named, if any; absent when it named none.
        public let variantId: EntityIdWithoutAgent?
        /// The type of value this field holds. It constrains the schema the LLM is asked to fill
        /// and the JSON type of the computed `value`.
        /// 
        /// - STRING / MULTILINE: a single string
        /// - MULTI_SELECT: a list of strings
        /// - BOOLEAN: `true` or `false`
        /// - NUMBER: a number
        /// 
        /// For a single select, use STRING or NUMBER together with `enumOptions`.
        /// 
        /// Shown in Agent Designer as "Value format" or "Field type".
        public let validationType: IntelligentFieldType
        /// Definition used by the LLM when generating this field's value. Shown in Agent Designer as "Define this field" (the evaluation instructions).
        public let definition: String
        /// The finite set of values this field may take. Omit to let the LLM produce any value of
        /// the `validationType`. Options may be added or removed later with the patch endpoint, as long
        /// as at least one remains. Option values must be unique. When this request updates an existing
        /// field, an option it keeps must keep its `label`; changing it is rejected. With `variantId`,
        /// the existing field is the one that variant has published; an option staged since then may
        /// still change its label. A field recreated after deletion may use any labels.
        /// 
        /// Shown in Agent Designer as "Select Options".
        public let enumOptions: [EnumOption]?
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
        /// ID that uniquely identifies this intelligent field
        public let fieldId: EntityId
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            entityType: EntityType,
            variantId: EntityIdWithoutAgent? = nil,
            validationType: IntelligentFieldType,
            definition: String,
            enumOptions: [EnumOption]? = nil,
            name: String,
            description: String? = nil,
            createdAt: Date,
            updatedAt: Date,
            status: CapabilityStatus,
            createdBy: ChangeAuthor? = nil,
            updatedBy: ChangeAuthor? = nil,
            fieldId: EntityId,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.entityType = entityType
            self.variantId = variantId
            self.validationType = validationType
            self.definition = definition
            self.enumOptions = enumOptions
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.status = status
            self.createdBy = createdBy
            self.updatedBy = updatedBy
            self.fieldId = fieldId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.entityType = try container.decode(EntityType.self, forKey: .entityType)
            self.variantId = try container.decodeIfPresent(EntityIdWithoutAgent.self, forKey: .variantId)
            self.validationType = try container.decode(IntelligentFieldType.self, forKey: .validationType)
            self.definition = try container.decode(String.self, forKey: .definition)
            self.enumOptions = try container.decodeIfPresent([EnumOption].self, forKey: .enumOptions)
            self.name = try container.decode(String.self, forKey: .name)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.createdAt = try container.decode(Date.self, forKey: .createdAt)
            self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
            self.status = try container.decode(CapabilityStatus.self, forKey: .status)
            self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
            self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
            self.fieldId = try container.decode(EntityId.self, forKey: .fieldId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.capabilityType, forKey: .capabilityType)
            try container.encode(self.entityType, forKey: .entityType)
            try container.encodeIfPresent(self.variantId, forKey: .variantId)
            try container.encode(self.validationType, forKey: .validationType)
            try container.encode(self.definition, forKey: .definition)
            try container.encodeIfPresent(self.enumOptions, forKey: .enumOptions)
            try container.encode(self.name, forKey: .name)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encode(self.createdAt, forKey: .createdAt)
            try container.encode(self.updatedAt, forKey: .updatedAt)
            try container.encode(self.status, forKey: .status)
            try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
            try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
            try container.encode(self.fieldId, forKey: .fieldId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case capabilityType
            case entityType
            case variantId
            case validationType
            case definition
            case enumOptions
            case name
            case description
            case createdAt
            case updatedAt
            case status
            case createdBy
            case updatedBy
            case fieldId
        }
    }

    public struct ConversationKickoff: Codable, Hashable, Sendable {
        public let capabilityType: String = "CONVERSATION_KICKOFF"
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
        /// ID that uniquely identifies this Conversation Kickoff.
        public let kickoffId: EntityId
        /// The Function version this kickoff runs. Absent when the app's own handler runs it.
        public let functionBinding: FunctionVersionBinding?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            name: String,
            description: String? = nil,
            createdAt: Date,
            updatedAt: Date,
            status: CapabilityStatus,
            createdBy: ChangeAuthor? = nil,
            updatedBy: ChangeAuthor? = nil,
            kickoffId: EntityId,
            functionBinding: FunctionVersionBinding? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.status = status
            self.createdBy = createdBy
            self.updatedBy = updatedBy
            self.kickoffId = kickoffId
            self.functionBinding = functionBinding
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.name = try container.decode(String.self, forKey: .name)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.createdAt = try container.decode(Date.self, forKey: .createdAt)
            self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
            self.status = try container.decode(CapabilityStatus.self, forKey: .status)
            self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
            self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
            self.kickoffId = try container.decode(EntityId.self, forKey: .kickoffId)
            self.functionBinding = try container.decodeIfPresent(FunctionVersionBinding.self, forKey: .functionBinding)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.capabilityType, forKey: .capabilityType)
            try container.encode(self.name, forKey: .name)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encode(self.createdAt, forKey: .createdAt)
            try container.encode(self.updatedAt, forKey: .updatedAt)
            try container.encode(self.status, forKey: .status)
            try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
            try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
            try container.encode(self.kickoffId, forKey: .kickoffId)
            try container.encodeIfPresent(self.functionBinding, forKey: .functionBinding)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case capabilityType
            case name
            case description
            case createdAt
            case updatedAt
            case status
            case createdBy
            case updatedBy
            case kickoffId
            case functionBinding
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case capabilityType
    }
}