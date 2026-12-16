import Foundation

/// An action form that the person filled in.
public struct ActionFormSubmission: Codable, Hashable, Sendable {
    /// The `id` of the action form in Magi's answer.
    public let actionFormId: String
    /// Map of parameter IDs to the values the person gave. Give a value for each required field.
    public let parameters: [String: JSONValue]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        actionFormId: String,
        parameters: [String: JSONValue],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.actionFormId = actionFormId
        self.parameters = parameters
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.actionFormId = try container.decode(String.self, forKey: .actionFormId)
        self.parameters = try container.decode([String: JSONValue].self, forKey: .parameters)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.actionFormId, forKey: .actionFormId)
        try container.encode(self.parameters, forKey: .parameters)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case actionFormId
        case parameters
    }
}