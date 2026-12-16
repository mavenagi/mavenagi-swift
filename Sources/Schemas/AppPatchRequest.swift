import Foundation

/// The fields to change. Leave a field out to keep it. Set a text field to null to clear it; send `[]` to empty a list.
public struct AppPatchRequest: Codable, Hashable, Sendable {
    /// Display name shown in the app directory. At most 191 characters.
    public let name: String?
    /// Full description shown on the app's detail page.
    public let description: Nullable<String>?
    /// One-line summary shown on the app's card in the directory listing. At most 191 characters.
    public let shortDescription: Nullable<String>?
    /// Categories the app is filed under in the directory.
    public let categories: [AppCategory]?
    /// The kinds of functionality the app provides, such as actions, triggers, or knowledge bases.
    public let capabilities: [AppCapability]?
    /// Guidance shown while installing the app, for example how to obtain the credentials it asks for.
    public let installationInstructions: Nullable<String>?
    /// Guidance shown once the app is installed.
    public let instructions: Nullable<String>?
    /// Supporting links, such as documentation or a privacy policy.
    public let links: [Link]?
    /// The settings the app accepts, which the person installing it fills in.
    public let settingsSchema: SettingsSchema?
    /// The Maven API permissions the app's Functions get when they run. You can request only permissions you hold yourself. The list is stored with each permission once, and a list too long for the app's token is refused with a 400.
    public let requestedPermissions: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String? = nil,
        description: Nullable<String>? = nil,
        shortDescription: Nullable<String>? = nil,
        categories: [AppCategory]? = nil,
        capabilities: [AppCapability]? = nil,
        installationInstructions: Nullable<String>? = nil,
        instructions: Nullable<String>? = nil,
        links: [Link]? = nil,
        settingsSchema: SettingsSchema? = nil,
        requestedPermissions: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.description = description
        self.shortDescription = shortDescription
        self.categories = categories
        self.capabilities = capabilities
        self.installationInstructions = installationInstructions
        self.instructions = instructions
        self.links = links
        self.settingsSchema = settingsSchema
        self.requestedPermissions = requestedPermissions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.description = try container.decodeNullableIfPresent(String.self, forKey: .description)
        self.shortDescription = try container.decodeNullableIfPresent(String.self, forKey: .shortDescription)
        self.categories = try container.decodeIfPresent([AppCategory].self, forKey: .categories)
        self.capabilities = try container.decodeIfPresent([AppCapability].self, forKey: .capabilities)
        self.installationInstructions = try container.decodeNullableIfPresent(String.self, forKey: .installationInstructions)
        self.instructions = try container.decodeNullableIfPresent(String.self, forKey: .instructions)
        self.links = try container.decodeIfPresent([Link].self, forKey: .links)
        self.settingsSchema = try container.decodeIfPresent(SettingsSchema.self, forKey: .settingsSchema)
        self.requestedPermissions = try container.decodeIfPresent([String].self, forKey: .requestedPermissions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeNullableIfPresent(self.description, forKey: .description)
        try container.encodeNullableIfPresent(self.shortDescription, forKey: .shortDescription)
        try container.encodeIfPresent(self.categories, forKey: .categories)
        try container.encodeIfPresent(self.capabilities, forKey: .capabilities)
        try container.encodeNullableIfPresent(self.installationInstructions, forKey: .installationInstructions)
        try container.encodeNullableIfPresent(self.instructions, forKey: .instructions)
        try container.encodeIfPresent(self.links, forKey: .links)
        try container.encodeIfPresent(self.settingsSchema, forKey: .settingsSchema)
        try container.encodeIfPresent(self.requestedPermissions, forKey: .requestedPermissions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case description
        case shortDescription
        case categories
        case capabilities
        case installationInstructions
        case instructions
        case links
        case settingsSchema
        case requestedPermissions
    }
}