import Foundation

/// An app your organization owns, as the apps API's `search` lists it. The apps API's `get` returns
/// the rest: its full description, logo, settings schema, instructions, links and preview URL.
public struct AppSummary: Codable, Hashable, Sendable {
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
        id: String,
        name: String,
        developerOrganizationId: String,
        visibility: AppVisibility,
        isAgentApp: Bool? = nil,
        shortDescription: String? = nil,
        categories: [AppCategory],
        capabilities: [AppCapability],
        requestedPermissions: [String],
        installCount: Int,
        deploymentType: DeploymentType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.name = name
        self.developerOrganizationId = developerOrganizationId
        self.visibility = visibility
        self.isAgentApp = isAgentApp
        self.shortDescription = shortDescription
        self.categories = categories
        self.capabilities = capabilities
        self.requestedPermissions = requestedPermissions
        self.installCount = installCount
        self.deploymentType = deploymentType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.developerOrganizationId = try container.decode(String.self, forKey: .developerOrganizationId)
        self.visibility = try container.decode(AppVisibility.self, forKey: .visibility)
        self.isAgentApp = try container.decodeIfPresent(Bool.self, forKey: .isAgentApp)
        self.shortDescription = try container.decodeIfPresent(String.self, forKey: .shortDescription)
        self.categories = try container.decode([AppCategory].self, forKey: .categories)
        self.capabilities = try container.decode([AppCapability].self, forKey: .capabilities)
        self.requestedPermissions = try container.decode([String].self, forKey: .requestedPermissions)
        self.installCount = try container.decode(Int.self, forKey: .installCount)
        self.deploymentType = try container.decode(DeploymentType.self, forKey: .deploymentType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.developerOrganizationId, forKey: .developerOrganizationId)
        try container.encode(self.visibility, forKey: .visibility)
        try container.encodeIfPresent(self.isAgentApp, forKey: .isAgentApp)
        try container.encodeIfPresent(self.shortDescription, forKey: .shortDescription)
        try container.encode(self.categories, forKey: .categories)
        try container.encode(self.capabilities, forKey: .capabilities)
        try container.encode(self.requestedPermissions, forKey: .requestedPermissions)
        try container.encode(self.installCount, forKey: .installCount)
        try container.encode(self.deploymentType, forKey: .deploymentType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case name
        case developerOrganizationId
        case visibility
        case isAgentApp
        case shortDescription
        case categories
        case capabilities
        case requestedPermissions
        case installCount
        case deploymentType
    }
}