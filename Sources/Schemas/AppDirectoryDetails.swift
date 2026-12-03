import Foundation

/// What an app's page in the app directory shows about installing and using it. Its organization sets these.
public struct AppDirectoryDetails: Codable, Hashable, Sendable {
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
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        installationInstructions: String? = nil,
        instructions: String? = nil,
        links: [Link],
        settingsSchema: SettingsSchema,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.installationInstructions = installationInstructions
        self.instructions = instructions
        self.links = links
        self.settingsSchema = settingsSchema
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.installationInstructions = try container.decodeIfPresent(String.self, forKey: .installationInstructions)
        self.instructions = try container.decodeIfPresent(String.self, forKey: .instructions)
        self.links = try container.decode([Link].self, forKey: .links)
        self.settingsSchema = try container.decode(SettingsSchema.self, forKey: .settingsSchema)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.installationInstructions, forKey: .installationInstructions)
        try container.encodeIfPresent(self.instructions, forKey: .instructions)
        try container.encode(self.links, forKey: .links)
        try container.encode(self.settingsSchema, forKey: .settingsSchema)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case installationInstructions
        case instructions
        case links
        case settingsSchema
    }
}