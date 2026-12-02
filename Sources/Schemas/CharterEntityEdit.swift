import Foundation

public struct CharterEntityEdit: Codable, Hashable, Sendable {
    /// Represents an edit made to a charter.
    public let edit: CharterEdit
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        edit: CharterEdit,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.edit = edit
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.edit = try container.decode(CharterEdit.self, forKey: .edit)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.edit, forKey: .edit)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case edit
    }
}