import Foundation

/// When a scheduled trigger fires.
/// 
/// Without `at`, fires about once per interval: Maven chooses when within each interval and
/// spreads triggers across it. With `at`, fires at that local time in `timezone`, on `day` for a
/// weekly schedule; a time a daylight-saving change skips fires later by the change's length,
/// and one it repeats fires once. Either way a fire can be late. Fires missed while Maven was
/// unavailable are not made up: the schedule fires once and carries on. A disabled or
/// uninstalled trigger fires nothing while it is off; enabling or reinstalling it starts again
/// at its next due time, with no fire at once.
/// 
/// If the previous fire is still being delivered when the next one is due, the new fire is
/// recorded as a `SUPPRESSED` trigger execution and not sent.
/// 
/// To stop a schedule, disable the trigger, remove the schedule, or set `endAt` or `maxFires`.
public struct TriggerSchedule: Codable, Hashable, Sendable {
    /// How often the trigger fires.
    public let spec: ScheduleSpec
    /// No fires after this time.
    public let endAt: Date?
    /// Stops after this many fires, counted from when the schedule last changed. Registering
    /// or patching the same schedule again keeps the count. Changing `spec` (its `every`, `at`,
    /// `timezone` or `day`), `endAt` or `maxFires` counts as a new schedule and restarts the
    /// count, so raising `maxFires` from 3 to 5 allows 5 more fires.
    public let maxFires: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        spec: ScheduleSpec,
        endAt: Date? = nil,
        maxFires: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.spec = spec
        self.endAt = endAt
        self.maxFires = maxFires
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.spec = try container.decode(ScheduleSpec.self, forKey: .spec)
        self.endAt = try container.decodeIfPresent(Date.self, forKey: .endAt)
        self.maxFires = try container.decodeIfPresent(Int.self, forKey: .maxFires)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.spec, forKey: .spec)
        try container.encodeIfPresent(self.endAt, forKey: .endAt)
        try container.encodeIfPresent(self.maxFires, forKey: .maxFires)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case spec
        case endAt
        case maxFires
    }
}