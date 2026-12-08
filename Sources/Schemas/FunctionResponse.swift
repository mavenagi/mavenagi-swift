import Foundation

public struct FunctionResponse: Codable, Hashable, Sendable {
    /// The ID of the function. `appId` is the app that owns it.
    public let functionId: EntityIdWithoutAgent
    /// What the function is written to run as. Absent only on a function created before function
    /// types existed; a PUT does not set it on one.
    public let functionType: FunctionType?
    /// ACTIVE or INACTIVE. A deleted function is never returned.
    public let status: FunctionStatus
    /// The ID of the function's published version. Null until a version has been published.
    public let publishedVersionId: Nullable<EntityIdWithoutAgent>
    /// The ID of the function's most recent version, published or not. Null while the function
    /// has no version.
    /// 
    /// Version `referenceId`s are opaque and server-generated, of the form
    /// `functionversion_<cuid2>`. They carry no order.
    public let latestVersionId: Nullable<EntityIdWithoutAgent>
    public let createdAt: Date
    /// When the function itself last changed: created, its status changed, or a version
    /// published. Creating a version does not change it.
    public let updatedAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        functionId: EntityIdWithoutAgent,
        functionType: FunctionType? = nil,
        status: FunctionStatus,
        publishedVersionId: Nullable<EntityIdWithoutAgent>,
        latestVersionId: Nullable<EntityIdWithoutAgent>,
        createdAt: Date,
        updatedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.functionId = functionId
        self.functionType = functionType
        self.status = status
        self.publishedVersionId = publishedVersionId
        self.latestVersionId = latestVersionId
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.functionId = try container.decode(EntityIdWithoutAgent.self, forKey: .functionId)
        self.functionType = try container.decodeIfPresent(FunctionType.self, forKey: .functionType)
        self.status = try container.decode(FunctionStatus.self, forKey: .status)
        self.publishedVersionId = try container.decode(Nullable<EntityIdWithoutAgent>.self, forKey: .publishedVersionId)
        self.latestVersionId = try container.decode(Nullable<EntityIdWithoutAgent>.self, forKey: .latestVersionId)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.functionId, forKey: .functionId)
        try container.encodeIfPresent(self.functionType, forKey: .functionType)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.publishedVersionId, forKey: .publishedVersionId)
        try container.encode(self.latestVersionId, forKey: .latestVersionId)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case functionId
        case functionType
        case status
        case publishedVersionId
        case latestVersionId
        case createdAt
        case updatedAt
    }
}