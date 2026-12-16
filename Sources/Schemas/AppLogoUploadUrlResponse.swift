import Foundation

public struct AppLogoUploadUrlResponse: Codable, Hashable, Sendable {
    /// Presigned URL to send the logo's bytes to in an HTTP PUT. It is valid for a short time only.
    public let uploadUrl: String
    /// Presigned URL that the logo can be read from after the upload. It is valid for a short time only.
    public let logoUrl: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        uploadUrl: String,
        logoUrl: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.uploadUrl = uploadUrl
        self.logoUrl = logoUrl
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.uploadUrl = try container.decode(String.self, forKey: .uploadUrl)
        self.logoUrl = try container.decode(String.self, forKey: .logoUrl)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.uploadUrl, forKey: .uploadUrl)
        try container.encode(self.logoUrl, forKey: .logoUrl)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case uploadUrl
        case logoUrl
    }
}