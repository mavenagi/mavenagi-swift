import Foundation

public enum EntityEdit: Codable, Hashable, Sendable {
    /// Represents an edit made to a charter.
    case charter(Charter)
    /// Represents an edit made to an intelligent field.
    case intelligentField(IntelligentField)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .editType)
        switch discriminant {
        case "charter":
            self = .charter(try Charter(from: decoder))
        case "intelligentField":
            self = .intelligentField(try IntelligentField(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        switch self {
        case .charter(let data):
            try data.encode(to: encoder)
        case .intelligentField(let data):
            try data.encode(to: encoder)
        }
    }

    /// Represents an edit made to an intelligent field.
    public struct IntelligentField: Codable, Hashable, Sendable {
        public let editType: String = "intelligentField"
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
            try container.encode(self.editType, forKey: .editType)
            try container.encode(self.edit, forKey: .edit)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case editType
            case edit
        }
    }

    /// Represents an edit made to a charter.
    public struct Charter: Codable, Hashable, Sendable {
        public let editType: String = "charter"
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
            try container.encode(self.editType, forKey: .editType)
            try container.encode(self.edit, forKey: .edit)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case editType
            case edit
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case editType
    }
}