import Foundation

/// How often a scheduled trigger fires. Only `interval` is supported today; cron schedules are
/// planned as another member.
public enum ScheduleSpec: Codable, Hashable, Sendable {
    case interval(Interval)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .scheduleType)
        switch discriminant {
        case "interval":
            self = .interval(try Interval(from: decoder))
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
        case .interval(let data):
            try data.encode(to: encoder)
        }
    }

    public struct Interval: Codable, Hashable, Sendable {
        public let scheduleType: String = "interval"
        public let every: ScheduleInterval
        /// The local time to fire, as a 24-hour `HH:mm` time from "00:00" to "23:59", e.g. "09:00". Requires `timezone`, and `day` when `every` is `WEEK`.
        public let at: String?
        /// The IANA timezone `at` is read in (e.g. "America/New_York"). Required with `at`, and not allowed without it. Fixed offsets (e.g. "-08:00") and legacy IDs (e.g. "EST") are accepted, but they do not follow daylight saving. Clients can prefill it from the agent's `defaultTimezone`.
        public let timezone: String?
        /// The day of the week a weekly schedule fires on. Required when `every` is `WEEK` and `at` is set; not allowed with `DAY` or without `at`.
        public let day: DayOfWeek?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            every: ScheduleInterval,
            at: String? = nil,
            timezone: String? = nil,
            day: DayOfWeek? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.every = every
            self.at = at
            self.timezone = timezone
            self.day = day
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.every = try container.decode(ScheduleInterval.self, forKey: .every)
            self.at = try container.decodeIfPresent(String.self, forKey: .at)
            self.timezone = try container.decodeIfPresent(String.self, forKey: .timezone)
            self.day = try container.decodeIfPresent(DayOfWeek.self, forKey: .day)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.scheduleType, forKey: .scheduleType)
            try container.encode(self.every, forKey: .every)
            try container.encodeIfPresent(self.at, forKey: .at)
            try container.encodeIfPresent(self.timezone, forKey: .timezone)
            try container.encodeIfPresent(self.day, forKey: .day)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case scheduleType
            case every
            case at
            case timezone
            case day
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case scheduleType
    }
}