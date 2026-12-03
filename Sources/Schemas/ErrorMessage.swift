import Foundation

public struct ErrorMessage: Codable, Hashable, Sendable {
    /// HTTP status code returned by the API.
    public let status: Int?
    /// HTTP reason phrase for the status code.
    public let error: String?
    /// Human-readable error details.
    public let message: String?
    /// Machine-readable reason for the failure, when the API defines one. Match on this rather than on `message`, whose wording may change.
    public let reason: ErrorReason?
    /// The fields the request was rejected for, each with its own message. Set with reason `INVALID_SETTINGS`.
    public let fieldErrors: [FieldError]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        status: Int? = nil,
        error: String? = nil,
        message: String? = nil,
        reason: ErrorReason? = nil,
        fieldErrors: [FieldError]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.status = status
        self.error = error
        self.message = message
        self.reason = reason
        self.fieldErrors = fieldErrors
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decodeIfPresent(Int.self, forKey: .status)
        self.error = try container.decodeIfPresent(String.self, forKey: .error)
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.reason = try container.decodeIfPresent(ErrorReason.self, forKey: .reason)
        self.fieldErrors = try container.decodeIfPresent([FieldError].self, forKey: .fieldErrors)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.error, forKey: .error)
        try container.encodeIfPresent(self.message, forKey: .message)
        try container.encodeIfPresent(self.reason, forKey: .reason)
        try container.encodeIfPresent(self.fieldErrors, forKey: .fieldErrors)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case status
        case error
        case message
        case reason
        case fieldErrors
    }
}