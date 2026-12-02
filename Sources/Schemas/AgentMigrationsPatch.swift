import Foundation

/// A change to an agent's `AgentMigrations`. An absent field is left as it is.
public struct AgentMigrationsPatch: Codable, Hashable, Sendable {
    /// Whether the agent's charters decide how it answers. See `AgentMigrations.charterMode`.
    public let charterMode: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        charterMode: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.charterMode = charterMode
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.charterMode = try container.decodeIfPresent(Bool.self, forKey: .charterMode)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.charterMode, forKey: .charterMode)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case charterMode
    }
}