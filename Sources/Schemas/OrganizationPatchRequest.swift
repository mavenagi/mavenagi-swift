import Foundation

public struct OrganizationPatchRequest: Codable, Hashable, Sendable {
    /// The name of the organization.
    public let name: String?
    /// The default language for the organization in ISO 639-1 code format.
    public let defaultLanguage: String?
    /// Archive the organization with `INACTIVE`, or bring an archived organization back with `ACTIVE`. Archiving fails with a conflict while any of the organization's agents is `ACTIVE`: archive the agents first. See `Organization.status`.
    public let status: OrganizationStatus?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String? = nil,
        defaultLanguage: String? = nil,
        status: OrganizationStatus? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.defaultLanguage = defaultLanguage
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.defaultLanguage = try container.decodeIfPresent(String.self, forKey: .defaultLanguage)
        self.status = try container.decodeIfPresent(OrganizationStatus.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.defaultLanguage, forKey: .defaultLanguage)
        try container.encodeIfPresent(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case defaultLanguage
        case status
    }
}