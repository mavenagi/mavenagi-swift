import Foundation

public struct FunctionVersionResponse: Codable, Hashable, Sendable {
    /// The ID of the version. `appId` is the app that owns the function. Version `referenceId`s
    /// are opaque and server-generated, of the form `functionversion_<cuid2>`, and carry no
    /// order; `versions/search` returns versions in creation order.
    public let versionId: EntityIdWithoutAgent
    /// The ID of the function the version belongs to.
    public let functionId: EntityIdWithoutAgent
    /// The function's input parameters, keyed by name, each with its JSON type.
    public let parameters: [String: FunctionParameterType]
    public let createdAt: Date
    /// When the version was first published. It stays released after another version is published.
    /// Absent for a draft.
    public let releasedAt: Date?
    /// Whether this is the function's `publishedVersionId`.
    public let published: Bool
    /// The function's source code.
    public let code: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        versionId: EntityIdWithoutAgent,
        functionId: EntityIdWithoutAgent,
        parameters: [String: FunctionParameterType],
        createdAt: Date,
        releasedAt: Date? = nil,
        published: Bool,
        code: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.versionId = versionId
        self.functionId = functionId
        self.parameters = parameters
        self.createdAt = createdAt
        self.releasedAt = releasedAt
        self.published = published
        self.code = code
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.versionId = try container.decode(EntityIdWithoutAgent.self, forKey: .versionId)
        self.functionId = try container.decode(EntityIdWithoutAgent.self, forKey: .functionId)
        self.parameters = try container.decode([String: FunctionParameterType].self, forKey: .parameters)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.releasedAt = try container.decodeIfPresent(Date.self, forKey: .releasedAt)
        self.published = try container.decode(Bool.self, forKey: .published)
        self.code = try container.decode(String.self, forKey: .code)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.versionId, forKey: .versionId)
        try container.encode(self.functionId, forKey: .functionId)
        try container.encode(self.parameters, forKey: .parameters)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encodeIfPresent(self.releasedAt, forKey: .releasedAt)
        try container.encode(self.published, forKey: .published)
        try container.encode(self.code, forKey: .code)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case versionId
        case functionId
        case parameters
        case createdAt
        case releasedAt
        case published
        case code
    }
}