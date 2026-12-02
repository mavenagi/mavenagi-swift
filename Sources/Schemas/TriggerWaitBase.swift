import Foundation

public struct TriggerWaitBase: Codable, Hashable, Sendable {
    /// How long to wait, from 5 minutes to 30 days. Not exact: the trigger fires no earlier than
    /// this, usually within a few minutes after it, and later if Maven is catching up after an
    /// outage.
    public let after: TimeSpan
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        after: TimeSpan,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.after = after
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.after = try container.decode(TimeSpan.self, forKey: .after)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.after, forKey: .after)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case after
    }
}