import Foundation

public struct ExecuteFunctionResponse: Codable, Hashable, Sendable {
    /// SUCCESS when the function returned. ERROR when the function's own code threw;
    /// `errorMessage` then holds its message. A failure to run the function at all fails the
    /// request instead.
    public let status: ActionExecutionStatus
    /// What the function returned, when status is SUCCESS.
    public let data: JSONValue?
    /// The error the function threw, when status is ERROR.
    public let errorMessage: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        status: ActionExecutionStatus,
        data: JSONValue? = nil,
        errorMessage: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.status = status
        self.data = data
        self.errorMessage = errorMessage
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decode(ActionExecutionStatus.self, forKey: .status)
        self.data = try container.decodeIfPresent(JSONValue.self, forKey: .data)
        self.errorMessage = try container.decodeIfPresent(String.self, forKey: .errorMessage)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.data, forKey: .data)
        try container.encodeIfPresent(self.errorMessage, forKey: .errorMessage)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case status
        case data
        case errorMessage
    }
}