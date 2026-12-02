import Foundation

/// Fires once per day or per week. Without `at`, Maven picks the time within each interval
/// and spreads triggers across it; a day is then any 24 hours and a week any 7 days, not a
/// calendar day or week in a timezone. With `at`, it fires at that wall-clock time in
/// `timezone`, so a daily report can land at 09:00 New York time through daylight-saving
/// changes. Triggers set to the same time are not spread out.
public struct IntervalSchedule: Codable, Hashable, Sendable {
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
        try container.encode(self.every, forKey: .every)
        try container.encodeIfPresent(self.at, forKey: .at)
        try container.encodeIfPresent(self.timezone, forKey: .timezone)
        try container.encodeIfPresent(self.day, forKey: .day)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case every
        case at
        case timezone
        case day
    }
}