import Foundation

public struct EventTriggerResponse: Codable, Hashable, Sendable {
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