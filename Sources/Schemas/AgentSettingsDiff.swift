import Foundation

/// The versioned agent settings of two variants when at least one differs: `before` is them as `fromVariantId` serves them (for `diffWorkingSet`, the snapshot) and `after` as `toVariantId` serves them (with the staged edits). Each side holds every setting in scope, changed or not. Compared by value, so two versions holding the same text are no difference.
public struct AgentSettingsDiff: Codable, Hashable, Sendable {
    /// The settings whose value differs. Never empty.
    public let changed: JSONValue
    /// The settings as the `before` side serves them. A setting that holds no value is absent.
    public let before: VersionedAgentSettings
    /// The settings as the `after` side serves them. A setting that holds no value is absent.
    public let after: VersionedAgentSettings
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        changed: JSONValue,
        before: VersionedAgentSettings,
        after: VersionedAgentSettings,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.changed = changed
        self.before = before
        self.after = after
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.changed = try container.decode(JSONValue.self, forKey: .changed)
        self.before = try container.decode(VersionedAgentSettings.self, forKey: .before)
        self.after = try container.decode(VersionedAgentSettings.self, forKey: .after)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.changed, forKey: .changed)
        try container.encode(self.before, forKey: .before)
        try container.encode(self.after, forKey: .after)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case changed
        case before
        case after
    }
}