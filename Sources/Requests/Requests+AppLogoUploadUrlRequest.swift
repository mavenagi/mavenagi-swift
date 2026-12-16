import Foundation

extension Requests {
    public struct AppLogoUploadUrlRequest: Codable, Hashable, Sendable {
        /// The file's media type, `image/png`, `image/jpeg` or `image/svg+xml`.
        public let contentType: String
        /// The file's size in bytes, at most 2097152 (2 MB).
        public let contentLength: Int
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            contentType: String,
            contentLength: Int,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.contentType = contentType
            self.contentLength = contentLength
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.contentType = try container.decode(String.self, forKey: .contentType)
            self.contentLength = try container.decode(Int.self, forKey: .contentLength)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.contentType, forKey: .contentType)
            try container.encode(self.contentLength, forKey: .contentLength)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case contentType
            case contentLength
        }
    }
}