import Foundation

public struct IntelligentFieldEntityEdit: Codable, Hashable, Sendable {
    /// Represents an edit made to an intelligent field.
    public let edit: IntelligentFieldEdit
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        edit: IntelligentFieldEdit,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.edit = edit
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.edit = try container.decode(IntelligentFieldEdit.self, forKey: .edit)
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