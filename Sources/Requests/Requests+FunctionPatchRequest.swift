import Foundation

extension Requests {
    public struct FunctionPatchRequest: Codable, Hashable, Sendable {
        /// The function's new status, ACTIVE or INACTIVE. Omit to leave it unchanged. DELETED is
        /// rejected; use `delete` instead.
        public let status: FunctionStatus?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            status: FunctionStatus? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.status = status
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.status = try container.decodeIfPresent(FunctionStatus.self, forKey: .status)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.status, forKey: .status)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case status
        }
    }
}