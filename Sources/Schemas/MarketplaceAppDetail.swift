import Foundation

/// A detailed app definition used when rendering an app detail page within the app directory.
/// The installationInstructions, instructions and links have their placeholders filled in for the agent,
/// and, once the app is installed, so does the previewUrl. Before the app is installed, settings
/// placeholders in the instructions are left as written, such as `${settings.region}`. See [Placeholders](https://developers.mavenagi.com/docs/documentation/configuration-and-integration/placeholders).
public struct MarketplaceAppDetail: Codable, Hashable, Sendable {
    /// URL of a preview image or demo for the app's detail page. May use [placeholders](https://developers.mavenagi.com/docs/documentation/configuration-and-integration/placeholders) such as
    /// `${appHost}` and `${settings.region}`.
    public let previewUrl: String?
    /// Unique, immutable identifier for the app, used as `appId` everywhere in the API.
    public let id: String
    /// Display name shown in the app directory.
    public let name: String
    /// Id of the organization that authored the app, which is not the organization it is installed in.
    public let developerOrganizationId: String
    /// Public profile of the authoring organization, for attribution in the directory.
    public let creator: DeveloperOrganization?
    /// Who can discover the app. PUBLIC is listed for every organization; PRIVATE is limited to the
    /// authoring organization and any organization it has been shared with; IN_DEVELOPMENT is not
    /// yet listed.
    public let visibility: AppVisibility
    /// URL of the app's logo. Presigned and short-lived when the logo is stored by Maven.
    public let logoUrl: String?
    /// Whether this app is an auto-provisioned agent app created for a specific agent.
    public let isAgentApp: Bool?
    /// Full description shown on the app's detail page.
    public let description: String?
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
    /// Whether this app is currently installed on the agent the request was scoped to.
    public let installed: AppInstalled
    /// The installation's stored configuration, as an object keyed by setting key. Present only
    /// when the app is installed on this agent. The keys mirror the app's `settingsSchema`, and a
    /// key is absent when it has never been set, except `image` and `section` keys, which are
    /// always present.
    /// 
    /// Values nest the way the schema does: a `section` entry holds an object of its fields, a
    /// `oneOf` entry an object of the selected option's fields alongside its `type` discriminator,
    /// and a `complexarray` entry a list of such objects.
    /// 
    /// Two entry types do not return what is stored:
    /// 
    /// - `image` entries return a short-lived presigned download URL, never the file's bytes. The
    ///   URL is returned whether or not a file was ever uploaded, so it does not show that an
    ///   image is set. Only an image that was removed returns an empty string.
    /// - `oauth` entries return `accessToken` redacted, with `scopes` and `status` intact, so the
    ///   connection still reads as connected without exposing the token.
    /// 
    /// Entries the app's schema marks as sensitive are redacted: `HIDDEN` becomes `********`, and
    /// `PARTIALLY_VISIBLE` keeps only the last three characters (`sk-live-abc` returns as
    /// `********abc`). Values of three characters or fewer are left alone. OAuth access tokens are
    /// redacted whatever the schema says.
    /// 
    /// Redacted values are safe to send back. Install compares each incoming value against the
    /// stored one and skips it when it is that value's redaction, so this object can be read,
    /// edited and written back whole without stripping anything — an untouched credential keeps
    /// its stored value rather than being overwritten with asterisks.
    public let settings: JSONValue?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        previewUrl: String? = nil,
        id: String,
        name: String,
        developerOrganizationId: String,
        creator: DeveloperOrganization? = nil,
        visibility: AppVisibility,
        logoUrl: String? = nil,
        isAgentApp: Bool? = nil,
        description: String? = nil,
        shortDescription: String? = nil,
        categories: [AppCategory],
        capabilities: [AppCapability],
        installationInstructions: String? = nil,
        instructions: String? = nil,
        links: [Link],
        settingsSchema: SettingsSchema,
        installed: AppInstalled,
        settings: JSONValue? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.previewUrl = previewUrl
        self.id = id
        self.name = name
        self.developerOrganizationId = developerOrganizationId
        self.creator = creator
        self.visibility = visibility
        self.logoUrl = logoUrl
        self.isAgentApp = isAgentApp
        self.description = description
        self.shortDescription = shortDescription
        self.categories = categories
        self.capabilities = capabilities
        self.installationInstructions = installationInstructions
        self.instructions = instructions
        self.links = links
        self.settingsSchema = settingsSchema
        self.installed = installed
        self.settings = settings
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.previewUrl = try container.decodeIfPresent(String.self, forKey: .previewUrl)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.developerOrganizationId = try container.decode(String.self, forKey: .developerOrganizationId)
        self.creator = try container.decodeIfPresent(DeveloperOrganization.self, forKey: .creator)
        self.visibility = try container.decode(AppVisibility.self, forKey: .visibility)
        self.logoUrl = try container.decodeIfPresent(String.self, forKey: .logoUrl)
        self.isAgentApp = try container.decodeIfPresent(Bool.self, forKey: .isAgentApp)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.shortDescription = try container.decodeIfPresent(String.self, forKey: .shortDescription)
        self.categories = try container.decode([AppCategory].self, forKey: .categories)
        self.capabilities = try container.decode([AppCapability].self, forKey: .capabilities)
        self.installationInstructions = try container.decodeIfPresent(String.self, forKey: .installationInstructions)
        self.instructions = try container.decodeIfPresent(String.self, forKey: .instructions)
        self.links = try container.decode([Link].self, forKey: .links)
        self.settingsSchema = try container.decode(SettingsSchema.self, forKey: .settingsSchema)
        self.installed = try container.decode(AppInstalled.self, forKey: .installed)
        self.settings = try container.decodeIfPresent(JSONValue.self, forKey: .settings)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.previewUrl, forKey: .previewUrl)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.developerOrganizationId, forKey: .developerOrganizationId)
        try container.encodeIfPresent(self.creator, forKey: .creator)
        try container.encode(self.visibility, forKey: .visibility)
        try container.encodeIfPresent(self.logoUrl, forKey: .logoUrl)
        try container.encodeIfPresent(self.isAgentApp, forKey: .isAgentApp)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.shortDescription, forKey: .shortDescription)
        try container.encode(self.categories, forKey: .categories)
        try container.encode(self.capabilities, forKey: .capabilities)
        try container.encodeIfPresent(self.installationInstructions, forKey: .installationInstructions)
        try container.encodeIfPresent(self.instructions, forKey: .instructions)
        try container.encode(self.links, forKey: .links)
        try container.encode(self.settingsSchema, forKey: .settingsSchema)
        try container.encode(self.installed, forKey: .installed)
        try container.encodeIfPresent(self.settings, forKey: .settings)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case previewUrl
        case id
        case name
        case developerOrganizationId
        case creator
        case visibility
        case logoUrl
        case isAgentApp
        case description
        case shortDescription
        case categories
        case capabilities
        case installationInstructions
        case instructions
        case links
        case settingsSchema
        case installed
        case settings
    }
}