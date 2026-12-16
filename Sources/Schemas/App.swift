import Foundation

/// An app your organization owns, with how Maven hosts it.
/// The instructions, installationInstructions, previewUrl and links are as written, placeholders included.
/// The hosting fields are App Studio's, so only the prerelease SDK has them.
public struct App: Codable, Hashable, Sendable {
    /// URL of a preview image or demo for the app's detail page. May use [placeholders](https://developers.mavenagi.com/docs/documentation/configuration-and-integration/placeholders) such as
    /// `${appHost}` and `${settings.region}`.
    public let previewUrl: String?
    /// Unique, immutable identifier for the app, used as `appId` everywhere in the API.
    public let id: String
    /// Display name shown in the app directory.
    public let name: String
    /// Id of the organization that authored the app, which is not the organization it is installed in.
    public let developerOrganizationId: String
    /// Who can discover the app. PUBLIC is listed for every organization; PRIVATE is limited to the
    /// authoring organization and any organization it has been shared with; IN_DEVELOPMENT is not
    /// yet listed.
    public let visibility: AppVisibility
    /// Whether this app is an auto-provisioned agent app created for a specific agent.
    public let isAgentApp: Bool?
    /// One-line summary shown on the app's card in the directory listing.
    public let shortDescription: String?
    /// Categories the app is filed under in the directory.
    public let categories: [AppCategory]
    /// The kinds of functionality the app provides, such as actions, triggers, or knowledge bases.
    public let capabilities: [AppCapability]
    /// Full description shown on the app's detail page.
    public let description: String?
    /// Public profile of the authoring organization, for attribution in the directory.
    public let creator: DeveloperOrganization?
    /// URL of the app's logo. Presigned and short-lived when the logo is stored by Maven.
    public let logoUrl: String?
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
    /// The Maven API permissions the app gets: its Functions when they run, and an app with a hosted
    /// deployment when it calls the API.
    public let requestedPermissions: [String]
    /// The number of agents the app is installed on.
    public let installCount: Int
    /// How Maven hosts the app's code. `NONE` for an app whose code runs as Functions, which includes
    /// every app made through the apps API. The other values are apps with a hosted deployment, made in
    /// App Studio. Read-only.
    public let deploymentType: DeploymentType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        previewUrl: String? = nil,
        id: String,
        name: String,
        developerOrganizationId: String,
        visibility: AppVisibility,
        isAgentApp: Bool? = nil,
        shortDescription: String? = nil,
        categories: [AppCategory],
        capabilities: [AppCapability],
        description: String? = nil,
        creator: DeveloperOrganization? = nil,
        logoUrl: String? = nil,
        installationInstructions: String? = nil,
        instructions: String? = nil,
        links: [Link],
        settingsSchema: SettingsSchema,
        requestedPermissions: [String],
        installCount: Int,
        deploymentType: DeploymentType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.previewUrl = previewUrl
        self.id = id
        self.name = name
        self.developerOrganizationId = developerOrganizationId
        self.visibility = visibility
        self.isAgentApp = isAgentApp
        self.shortDescription = shortDescription
        self.categories = categories
        self.capabilities = capabilities
        self.description = description
        self.creator = creator
        self.logoUrl = logoUrl
        self.installationInstructions = installationInstructions
        self.instructions = instructions
        self.links = links
        self.settingsSchema = settingsSchema
        self.requestedPermissions = requestedPermissions
        self.installCount = installCount
        self.deploymentType = deploymentType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.previewUrl = try container.decodeIfPresent(String.self, forKey: .previewUrl)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.developerOrganizationId = try container.decode(String.self, forKey: .developerOrganizationId)
        self.visibility = try container.decode(AppVisibility.self, forKey: .visibility)
        self.isAgentApp = try container.decodeIfPresent(Bool.self, forKey: .isAgentApp)
        self.shortDescription = try container.decodeIfPresent(String.self, forKey: .shortDescription)
        self.categories = try container.decode([AppCategory].self, forKey: .categories)
        self.capabilities = try container.decode([AppCapability].self, forKey: .capabilities)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.creator = try container.decodeIfPresent(DeveloperOrganization.self, forKey: .creator)
        self.logoUrl = try container.decodeIfPresent(String.self, forKey: .logoUrl)
        self.installationInstructions = try container.decodeIfPresent(String.self, forKey: .installationInstructions)
        self.instructions = try container.decodeIfPresent(String.self, forKey: .instructions)
        self.links = try container.decode([Link].self, forKey: .links)
        self.settingsSchema = try container.decode(SettingsSchema.self, forKey: .settingsSchema)
        self.requestedPermissions = try container.decode([String].self, forKey: .requestedPermissions)
        self.installCount = try container.decode(Int.self, forKey: .installCount)
        self.deploymentType = try container.decode(DeploymentType.self, forKey: .deploymentType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.previewUrl, forKey: .previewUrl)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.developerOrganizationId, forKey: .developerOrganizationId)
        try container.encode(self.visibility, forKey: .visibility)
        try container.encodeIfPresent(self.isAgentApp, forKey: .isAgentApp)
        try container.encodeIfPresent(self.shortDescription, forKey: .shortDescription)
        try container.encode(self.categories, forKey: .categories)
        try container.encode(self.capabilities, forKey: .capabilities)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.creator, forKey: .creator)
        try container.encodeIfPresent(self.logoUrl, forKey: .logoUrl)
        try container.encodeIfPresent(self.installationInstructions, forKey: .installationInstructions)
        try container.encodeIfPresent(self.instructions, forKey: .instructions)
        try container.encode(self.links, forKey: .links)
        try container.encode(self.settingsSchema, forKey: .settingsSchema)
        try container.encode(self.requestedPermissions, forKey: .requestedPermissions)
        try container.encode(self.installCount, forKey: .installCount)
        try container.encode(self.deploymentType, forKey: .deploymentType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case previewUrl
        case id
        case name
        case developerOrganizationId
        case visibility
        case isAgentApp
        case shortDescription
        case categories
        case capabilities
        case description
        case creator
        case logoUrl
        case installationInstructions
        case instructions
        case links
        case settingsSchema
        case requestedPermissions
        case installCount
        case deploymentType
    }
}