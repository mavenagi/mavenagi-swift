import Foundation

/// Fires `after` the last matching event for the same entity. Each new matching event restarts
/// that entity's wait, and the trigger receives the last event. An entity that keeps receiving
/// events never fires: this is "inactive for `after`".
public struct DebounceWait: Codable, Hashable, Sendable {
    /// How long to wait, from 5 minutes to 30 days. Not exact: the trigger fires no earlier than
    /// this, usually within a few minutes after it, and later if Maven is catching up after an
    /// outage.
    public let after: TimeSpan
    /// The entity type each wait is for, among the entities the event references. For example,
    /// `CONVERSATION` keeps one wait per conversation. An event that references no entity of
    /// this type, or more than one, waits on its own.
    public let per: EntityType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        after: TimeSpan,
        per: EntityType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.after = after
        self.per = per
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.after = try container.decode(TimeSpan.self, forKey: .after)
        self.per = try container.decode(EntityType.self, forKey: .per)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.after, forKey: .after)
        try container.encode(self.per, forKey: .per)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case after
        case per
    }
}