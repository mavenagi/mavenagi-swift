import Foundation

public struct FunctionParameterTypeChange: Codable, Hashable, Sendable {
    public let name: String
    /// The type the bound version declares.
    public let from: FunctionParameterType
    /// The type the published version declares.
    public let to: FunctionParameterType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String,
        from: FunctionParameterType,
        to: FunctionParameterType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.from = from
        self.to = to
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.from = try container.decode(FunctionParameterType.self, forKey: .from)
        self.to = try container.decode(FunctionParameterType.self, forKey: .to)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.from, forKey: .from)
        try container.encode(self.to, forKey: .to)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case from
        case to
    }
}