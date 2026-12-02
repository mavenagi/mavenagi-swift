import Foundation

/// At most `max` deliveries in any rolling `window`: per trigger, or with `per`, per entity of
/// that type the event references (an event referencing none, or more than one, is not
/// limited). Deliveries over the limit are dropped, never queued or delayed, and
/// each one is recorded as a `SUPPRESSED` trigger execution. Only a delivery's first attempt
/// counts, so retries do not use up the window. Unlike a wait, the window is exact.
public struct TriggerRateLimit: Codable, Hashable, Sendable {
    /// Deliveries allowed per window. Defaults to 1.
    public let max: Int?
    /// The rolling window, from 5 minutes to 30 days.
    public let window: TimeSpan
    /// Counts deliveries per entity of this type that the event references, such as one limit
    /// per conversation. An event that references no entity of this type, or more than one, is
    /// not limited. Without `per`, the limit covers the whole trigger.
    public let per: EntityType?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        max: Int? = nil,
        window: TimeSpan,
        per: EntityType? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.max = max
        self.window = window
        self.per = per
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.max = try container.decodeIfPresent(Int.self, forKey: .max)
        self.window = try container.decode(TimeSpan.self, forKey: .window)
        self.per = try container.decodeIfPresent(EntityType.self, forKey: .per)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.max, forKey: .max)
        try container.encode(self.window, forKey: .window)
        try container.encodeIfPresent(self.per, forKey: .per)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case max
        case window
        case per
    }
}