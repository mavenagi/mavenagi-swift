import Foundation

public struct FieldError: Codable, Hashable, Sendable {
    /// JSON pointer to the rejected field, relative to the object that was rejected (for `INVALID_SETTINGS`, the settings), such as `/apiKey` or `/accounts/1/password`, or an empty string for that object as a whole.
    public let path: String
    /// Human-readable reason the field was rejected.
    public let message: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        path: String,
        message: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.path = path
        self.message = message
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.path = try container.decode(String.self, forKey: .path)
        self.message = try container.decode(String.self, forKey: .message)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.path, forKey: .path)
        try container.encode(self.message, forKey: .message)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case path
        case message
    }
}