import Foundation

public struct ExecuteFunctionRequest: Codable, Hashable, Sendable {
    /// The App ID of the function to execute. If not provided, the ID of the calling app will be used.
    public let appId: String?
    /// The ID of the version to invoke. Defaults to the function's `latestVersionId`; a function
    /// with no version returns 404.
    public let versionId: EntityIdWithoutAgent?
    /// The values to pass to the function, keyed by parameter name. Each must be a declared
    /// parameter of the version and match its type; any may be omitted. Defaults to no values.
    public let parameters: [String: JSONValue]?
    /// The context the function receives, such as `conversationId`, `user` or `transientData`.
    /// `organizationId` and `agentId` always come from the `X-Organization-Id` and `X-Agent-Id`
    /// headers and replace any values given here.
    public let context: [String: JSONValue]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        appId: String? = nil,
        versionId: EntityIdWithoutAgent? = nil,
        parameters: [String: JSONValue]? = nil,
        context: [String: JSONValue]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.appId = appId
        self.versionId = versionId
        self.parameters = parameters
        self.context = context
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
        self.versionId = try container.decodeIfPresent(EntityIdWithoutAgent.self, forKey: .versionId)
        self.parameters = try container.decodeIfPresent([String: JSONValue].self, forKey: .parameters)
        self.context = try container.decodeIfPresent([String: JSONValue].self, forKey: .context)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.appId, forKey: .appId)
        try container.encodeIfPresent(self.versionId, forKey: .versionId)
        try container.encodeIfPresent(self.parameters, forKey: .parameters)
        try container.encodeIfPresent(self.context, forKey: .context)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case appId
        case versionId
        case parameters
        case context
    }
}