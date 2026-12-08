import Foundation

extension Requests {
    public struct PartialUpdateRequest: Codable, Hashable, Sendable {
        /// The type of event the trigger handles. Only a trigger bound to a Function, after
        /// this request, takes it; for any other trigger the request fails with a 400, because
        /// the app that registered the trigger sets its type again on every install and update.
        public let type: EventTriggerType?
        /// Whether the trigger will be called by Maven.
        public let enabled: Bool?
        /// Narrows which events fire this trigger. Omitted leaves the current condition alone; an explicit null removes it, so the trigger fires for every event again.
        public let condition: Nullable<EventCondition>?
        /// Fires the trigger on a timer instead of on events. Omitted leaves the schedule alone; an explicit null removes it. Setting a different schedule resets its fire count; sending the same one keeps it. Changing `spec`, `endAt` or `maxFires` counts as a new schedule and restarts the count.
        public let schedule: Nullable<TriggerSchedule>?
        /// Fires the trigger some time after its event instead of immediately. Omitted leaves the wait alone; an explicit null removes it.
        public let wait: Nullable<TriggerWait>?
        /// Caps how often the trigger is delivered. Omitted leaves the rate limit alone; an explicit null removes it.
        public let rateLimit: Nullable<TriggerRateLimit>?
        /// The Function version to bind this trigger to. A null value unbinds it, so the app's
        /// own handler runs it again.
        /// 
        /// Bind a Function only to a trigger that your own app created, for example through Agent
        /// Designer or the Maven MCP server. An installed app registers its triggers again on every
        /// install and update, which replaces what it set, so a trigger it owns can stop matching the
        /// Function. To run new code in place of such a trigger, create a new trigger owned by your app
        /// and bind that. The Function itself can belong to any app.
        public let functionBinding: Nullable<FunctionVersionBinding>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            type: EventTriggerType? = nil,
            enabled: Bool? = nil,
            condition: Nullable<EventCondition>? = nil,
            schedule: Nullable<TriggerSchedule>? = nil,
            wait: Nullable<TriggerWait>? = nil,
            rateLimit: Nullable<TriggerRateLimit>? = nil,
            functionBinding: Nullable<FunctionVersionBinding>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.type = type
            self.enabled = enabled
            self.condition = condition
            self.schedule = schedule
            self.wait = wait
            self.rateLimit = rateLimit
            self.functionBinding = functionBinding
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.type = try container.decodeIfPresent(EventTriggerType.self, forKey: .type)
            self.enabled = try container.decodeIfPresent(Bool.self, forKey: .enabled)
            self.condition = try container.decodeNullableIfPresent(EventCondition.self, forKey: .condition)
            self.schedule = try container.decodeNullableIfPresent(TriggerSchedule.self, forKey: .schedule)
            self.wait = try container.decodeNullableIfPresent(TriggerWait.self, forKey: .wait)
            self.rateLimit = try container.decodeNullableIfPresent(TriggerRateLimit.self, forKey: .rateLimit)
            self.functionBinding = try container.decodeNullableIfPresent(FunctionVersionBinding.self, forKey: .functionBinding)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.type, forKey: .type)
            try container.encodeIfPresent(self.enabled, forKey: .enabled)
            try container.encodeNullableIfPresent(self.condition, forKey: .condition)
            try container.encodeNullableIfPresent(self.schedule, forKey: .schedule)
            try container.encodeNullableIfPresent(self.wait, forKey: .wait)
            try container.encodeNullableIfPresent(self.rateLimit, forKey: .rateLimit)
            try container.encodeNullableIfPresent(self.functionBinding, forKey: .functionBinding)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case enabled
            case condition
            case schedule
            case wait
            case rateLimit
            case functionBinding
        }
    }
}