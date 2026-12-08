import Foundation

extension Requests {
    public struct FunctionVersionRequest: Codable, Hashable, Sendable {
        /// The App ID of the function. If not provided, the ID of the calling app will be used.
        public let appId: String?
        /// The function's source code, a JavaScript or TypeScript module. Maven calls its default
        /// export with one object: `params` holds the values for the function's parameters,
        /// `settings` holds the installation settings of the function's app on the agent, and
        /// `context` holds `organizationId`, `agentId` and what the capability runs in, such as
        /// the conversation. The value the default export returns is the function's result.
        /// See [Writing the code](/docs/documentation/app-development/custom-capabilities#writing-the-code).
        public let code: String
        /// The function's input parameters, keyed by name, each with its JSON type.
        public let parameters: [String: FunctionParameterType]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            appId: String? = nil,
            code: String,
            parameters: [String: FunctionParameterType],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.appId = appId
            self.code = code
            self.parameters = parameters
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
            self.code = try container.decode(String.self, forKey: .code)
            self.parameters = try container.decode([String: FunctionParameterType].self, forKey: .parameters)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.appId, forKey: .appId)
            try container.encode(self.code, forKey: .code)
            try container.encode(self.parameters, forKey: .parameters)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case appId
            case code
            case parameters
        }
    }
}