import Foundation

public struct DirectoryFunction: Codable, Hashable, Sendable {
    /// The ID of the Function. `appId` is the app that owns it.
    public let functionId: EntityIdWithoutAgent
    /// What the Function is written to run as. Absent only on a Function created before Function types existed.
    public let functionType: FunctionType?
    /// Whether the Function's app is installed on the agent.
    public let installed: AppInstalled
    /// The ID of the Function's published version.
    public let publishedVersionId: EntityIdWithoutAgent
    /// The published version (`publishedVersionId`), with its parameters and code.
    public let version: FunctionVersionResponse
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        functionId: EntityIdWithoutAgent,
        functionType: FunctionType? = nil,
        installed: AppInstalled,
        publishedVersionId: EntityIdWithoutAgent,
        version: FunctionVersionResponse,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.functionId = functionId
        self.functionType = functionType
        self.installed = installed
        self.publishedVersionId = publishedVersionId
        self.version = version
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.functionId = try container.decode(EntityIdWithoutAgent.self, forKey: .functionId)
        self.functionType = try container.decodeIfPresent(FunctionType.self, forKey: .functionType)
        self.installed = try container.decode(AppInstalled.self, forKey: .installed)
        self.publishedVersionId = try container.decode(EntityIdWithoutAgent.self, forKey: .publishedVersionId)
        self.version = try container.decode(FunctionVersionResponse.self, forKey: .version)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.functionId, forKey: .functionId)
        try container.encodeIfPresent(self.functionType, forKey: .functionType)
        try container.encode(self.installed, forKey: .installed)
        try container.encode(self.publishedVersionId, forKey: .publishedVersionId)
        try container.encode(self.version, forKey: .version)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case functionId
        case functionType
        case installed
        case publishedVersionId
        case version
    }
}