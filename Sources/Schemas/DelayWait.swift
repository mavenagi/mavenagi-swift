import Foundation

/// Fires `after` the matching event.
public struct DelayWait: Codable, Hashable, Sendable {
    /// How long to wait, from 5 minutes to 30 days. Not exact: the trigger fires no earlier than
    /// this, usually within a few minutes after it, and later if Maven is catching up after an
    /// outage.
    public let after: TimeSpan
    /// Keeps one wait per entity of this type that the event references. While a wait is open
    /// for an entity, further matching events for it are ignored. An event that references no
    /// entity of this type, or more than one, waits on its own. Without `per`, every matching
    /// event waits on its own.
    public let per: EntityType?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        after: TimeSpan,
        per: EntityType? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.after = after
        self.per = per
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.after = try container.decode(TimeSpan.self, forKey: .after)
        self.per = try container.decodeIfPresent(EntityType.self, forKey: .per)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.after, forKey: .after)
        try container.encodeIfPresent(self.per, forKey: .per)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case after
        case per
    }
}