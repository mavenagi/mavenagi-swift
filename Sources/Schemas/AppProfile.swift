import Foundation

/// An app's full description, its author's profile and its logo. A search of the apps API leaves these out.
public struct AppProfile: Codable, Hashable, Sendable {
    /// Public profile of the authoring organization, for attribution in the directory.
    public let creator: DeveloperOrganization?
    /// URL of the app's logo. Presigned and short-lived when the logo is stored by Maven.
    public let logoUrl: String?
    /// Full description shown on the app's detail page.
    public let description: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        creator: DeveloperOrganization? = nil,
        logoUrl: String? = nil,
        description: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.creator = creator
        self.logoUrl = logoUrl
        self.description = description
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.creator = try container.decodeIfPresent(DeveloperOrganization.self, forKey: .creator)
        self.logoUrl = try container.decodeIfPresent(String.self, forKey: .logoUrl)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.creator, forKey: .creator)
        try container.encodeIfPresent(self.logoUrl, forKey: .logoUrl)
        try container.encodeIfPresent(self.description, forKey: .description)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case creator
        case logoUrl
        case description
    }
}