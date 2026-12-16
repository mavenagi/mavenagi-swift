import Foundation

/// An app's ID and name, and everything else its organization sets.
public struct AppRequest: Codable, Hashable, Sendable {
    /// One-line summary shown on the app's card in the directory listing.
    public let shortDescription: String?
    /// Categories the app is filed under in the directory.
    public let categories: [AppCategory]
    /// The kinds of functionality the app provides, such as actions, triggers, or knowledge bases.
    public let capabilities: [AppCapability]
    /// Guidance shown while installing the app, for example how to obtain the credentials it asks for.
    /// May use [placeholders](https://developers.mavenagi.com/docs/documentation/configuration-and-integration/placeholders) such as `${agentId}`.
    public let installationInstructions: String?
    /// Guidance shown once the app is installed. May use [placeholders](https://developers.mavenagi.com/docs/documentation/configuration-and-integration/placeholders), settings included.
    public let instructions: String?
    /// Supporting links published by the author, such as documentation or a privacy policy. Their URLs
    /// may use [placeholders](https://developers.mavenagi.com/docs/documentation/configuration-and-integration/placeholders) such as `${appHost}`, but never settings: links are public.
    public let links: [Link]
    /// The settings the app accepts. Drives the install form, and describes which values are files
    /// rather than plain values.
    public let settingsSchema: SettingsSchema
    /// The app's ID, unique across Maven: 3 to 24 lowercase letters, numbers or hyphens, with no two
    /// hyphens in a row. It can't begin with `integration`, `sandbox`, `production` or `development`,
    /// and can't be a reserved word such as `api`, `app`, `mcp` or `test`.
    public let id: String
    /// Display name shown in the app directory. At most 191 characters.
    public let name: String
    /// Full description shown on the app's detail page.
    public let description: String?
    /// The Maven API permissions the app's Functions get when they run, such as `read:conversations`.
    /// Defaults to none. You can request only permissions you hold yourself. A Function's token
    /// carries only the ones that act on one agent: `ask:agent`, `create:simulations`, `read:agents`,
    /// `edit:agents`, `read:organization`, and reading, editing and deleting conversations and
    /// documents. The list is stored with each permission once, and a list too long for the app's
    /// token is refused with a 400.
    public let requestedPermissions: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        shortDescription: String? = nil,
        categories: [AppCategory],
        capabilities: [AppCapability],
        installationInstructions: String? = nil,
        instructions: String? = nil,
        links: [Link],
        settingsSchema: SettingsSchema,
        id: String,
        name: String,
        description: String? = nil,
        requestedPermissions: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.shortDescription = shortDescription
        self.categories = categories
        self.capabilities = capabilities
        self.installationInstructions = installationInstructions
        self.instructions = instructions
        self.links = links
        self.settingsSchema = settingsSchema
        self.id = id
        self.name = name
        self.description = description
        self.requestedPermissions = requestedPermissions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.shortDescription = try container.decodeIfPresent(String.self, forKey: .shortDescription)
        self.categories = try container.decode([AppCategory].self, forKey: .categories)
        self.capabilities = try container.decode([AppCapability].self, forKey: .capabilities)
        self.installationInstructions = try container.decodeIfPresent(String.self, forKey: .installationInstructions)
        self.instructions = try container.decodeIfPresent(String.self, forKey: .instructions)
        self.links = try container.decode([Link].self, forKey: .links)
        self.settingsSchema = try container.decode(SettingsSchema.self, forKey: .settingsSchema)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.requestedPermissions = try container.decodeIfPresent([String].self, forKey: .requestedPermissions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.shortDescription, forKey: .shortDescription)
        try container.encode(self.categories, forKey: .categories)
        try container.encode(self.capabilities, forKey: .capabilities)
        try container.encodeIfPresent(self.installationInstructions, forKey: .installationInstructions)
        try container.encodeIfPresent(self.instructions, forKey: .instructions)
        try container.encode(self.links, forKey: .links)
        try container.encode(self.settingsSchema, forKey: .settingsSchema)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.requestedPermissions, forKey: .requestedPermissions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case shortDescription
        case categories
        case capabilities
        case installationInstructions
        case instructions
        case links
        case settingsSchema
        case id
        case name
        case description
        case requestedPermissions
    }
}