import Foundation

public struct FunctionParameterChanges: Codable, Hashable, Sendable {
    /// Parameters the published version declares and the bound version does not.
    public let added: [FunctionParameter]
    /// Parameters the bound version declares and the published version does not.
    public let removed: [FunctionParameter]
    /// Parameters both versions declare, with different types.
    public let typeChanged: [FunctionParameterTypeChange]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        added: [FunctionParameter],
        removed: [FunctionParameter],
        typeChanged: [FunctionParameterTypeChange],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.added = added
        self.removed = removed
        self.typeChanged = typeChanged
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.added = try container.decode([FunctionParameter].self, forKey: .added)
        self.removed = try container.decode([FunctionParameter].self, forKey: .removed)
        self.typeChanged = try container.decode([FunctionParameterTypeChange].self, forKey: .typeChanged)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.added, forKey: .added)
        try container.encode(self.removed, forKey: .removed)
        try container.encode(self.typeChanged, forKey: .typeChanged)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case added
        case removed
        case typeChanged
    }
}