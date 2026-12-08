import Foundation

public struct PublishFunctionRequest: Codable, Hashable, Sendable {
    /// The App ID of the function to publish. If not provided, the ID of the calling app will be used.
    public let appId: String?
    /// The ID of the version to publish. It must be a version of the function in the path, under
    /// the same app (`versionId.appId` is the function's app); any other version returns 404. A
    /// version whose deployment is still in progress returns 400.
    public let versionId: EntityIdWithoutAgent
    /// When set, the version is published only while this is still the function's newest version,
    /// deployed or not (the owner's `latestVersionId`). If a newer version has been created since,
    /// the request returns 409 Conflict.
    public let expectedLatestVersionId: EntityIdWithoutAgent?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        appId: String? = nil,
        versionId: EntityIdWithoutAgent,
        expectedLatestVersionId: EntityIdWithoutAgent? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.appId = appId
        self.versionId = versionId
        self.expectedLatestVersionId = expectedLatestVersionId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
        self.versionId = try container.decode(EntityIdWithoutAgent.self, forKey: .versionId)
        self.expectedLatestVersionId = try container.decodeIfPresent(EntityIdWithoutAgent.self, forKey: .expectedLatestVersionId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.appId, forKey: .appId)
        try container.encode(self.versionId, forKey: .versionId)
        try container.encodeIfPresent(self.expectedLatestVersionId, forKey: .expectedLatestVersionId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case appId
        case versionId
        case expectedLatestVersionId
    }
}