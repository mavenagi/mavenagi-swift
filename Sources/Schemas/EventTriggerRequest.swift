import Foundation

public struct EventTriggerRequest: Codable, Hashable, Sendable {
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
    /// The name of the trigger, displayed to end users. If not set, a name is derived from the app ID and trigger type.
    public let name: String?
    /// The description of what the event trigger does, shown in the Maven Dashboard
    public let description: String
    /// ID that uniquely identifies this event trigger
    public let triggerId: EntityIdBase
    /// The Function version to bind this trigger to. A bound trigger runs exactly this version.
    /// Omitting it keeps the trigger's existing binding.
    /// 
    /// Bind a Function only to a trigger that your own app created, for example through Agent
    /// Designer or the Maven MCP server. An installed app registers its triggers again on every
    /// install and update, which replaces what it set, so a trigger it owns can stop matching the
    /// Function. To run new code in place of such a trigger, create a new trigger owned by your app
    /// and bind that. The Function itself can belong to any app.
    public let functionBinding: FunctionVersionBinding?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: EventTriggerType,
        condition: EventCondition? = nil,
        schedule: TriggerSchedule? = nil,
        wait: TriggerWait? = nil,
        rateLimit: TriggerRateLimit? = nil,
        name: String? = nil,
        description: String,
        triggerId: EntityIdBase,
        functionBinding: FunctionVersionBinding? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.condition = condition
        self.schedule = schedule
        self.wait = wait
        self.rateLimit = rateLimit
        self.name = name
        self.description = description
        self.triggerId = triggerId
        self.functionBinding = functionBinding
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decode(EventTriggerType.self, forKey: .type)
        self.condition = try container.decodeIfPresent(EventCondition.self, forKey: .condition)
        self.schedule = try container.decodeIfPresent(TriggerSchedule.self, forKey: .schedule)
        self.wait = try container.decodeIfPresent(TriggerWait.self, forKey: .wait)
        self.rateLimit = try container.decodeIfPresent(TriggerRateLimit.self, forKey: .rateLimit)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.description = try container.decode(String.self, forKey: .description)
        self.triggerId = try container.decode(EntityIdBase.self, forKey: .triggerId)
        self.functionBinding = try container.decodeIfPresent(FunctionVersionBinding.self, forKey: .functionBinding)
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
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.triggerId, forKey: .triggerId)
        try container.encodeIfPresent(self.functionBinding, forKey: .functionBinding)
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
        case triggerId
        case functionBinding
    }
}