import Foundation

public struct Organization: Codable, Hashable, Sendable {
    /// The name of the organization.
    public let name: String
    /// The default language for the organization in ISO 639-1 code format.
    public let defaultLanguage: String
    /// ID that uniquely identifies this organization
    public let organizationId: EntityIdBase
    /// When the organization was created.
    public let createdAt: Date?
    /// When the organization was last changed, through `create` or `patch`. Maven's own upkeep of the organization, such as linking it to its sign-in provider, also moves it.
    public let updatedAt: Date?
    /// Who created the organization. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Who last changed the organization, as `updatedAt` dates it. Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// Whether the organization is archived (`INACTIVE`). Set through `patch`. Organizations start `ACTIVE`.
    public let status: OrganizationStatus
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String,
        defaultLanguage: String,
        organizationId: EntityIdBase,
        createdAt: Date? = nil,
        updatedAt: Date? = nil,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        status: OrganizationStatus,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.defaultLanguage = defaultLanguage
        self.organizationId = organizationId
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.defaultLanguage = try container.decode(String.self, forKey: .defaultLanguage)
        self.organizationId = try container.decode(EntityIdBase.self, forKey: .organizationId)
        self.createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decodeIfPresent(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.status = try container.decode(OrganizationStatus.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.defaultLanguage, forKey: .defaultLanguage)
        try container.encode(self.organizationId, forKey: .organizationId)
        try container.encodeIfPresent(self.createdAt, forKey: .createdAt)
        try container.encodeIfPresent(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
        try container.encode(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case defaultLanguage
        case organizationId
        case createdAt
        case updatedAt
        case createdBy
        case updatedBy
        case status
    }
}