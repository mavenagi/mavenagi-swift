import Foundation

public struct Agent: Codable, Hashable, Sendable {
    /// ID that uniquely identifies this action
    public let agentId: EntityId
    /// The name of the agent.
    public let name: String
    /// When the agent was created.
    public let createdAt: Date
    /// When the agent was last changed, through `patch`, `updateCharterMode`, or a `patchVersionedSettings` write of a setting that isn't versioned on the agent. Staging or publishing a setting versioned on the agent (see `migrations.versionedEntityTypes`) doesn't move it, and neither does a change to the agent's charters, actions, knowledge, or other resources. Maven's own upkeep of the agent, such as recording its default app, does.
    public let updatedAt: Date?
    /// Who created the agent. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Who last changed the agent, as `updatedAt` dates it. Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// The environment of the agent. Default is `DEMO`.
    public let environment: AgentEnvironment
    /// Whether the agent is archived (`INACTIVE`) or in use (`ACTIVE`). Agents start `ACTIVE`; set it through `patch`.
    public let status: AgentStatus
    /// The agent's default timezone. This is used when a timezone is not set on a conversation.
    public let defaultTimezone: String
    /// The PII categories that are enabled for the agent.
    /// Each user message (`userMessageType` `USER`, `HUMAN_AGENT` or `EXTERNAL_SYSTEM`) and each
    /// steering request is redacted before it is saved, and the original text is not kept. Bot responses,
    /// bot suggestions and action results are not redacted, and neither are attachments and form
    /// submissions.
    /// 
    /// A category can also match a number that isn't personal data, such as an order or tracking
    /// number. The saved message then shows asterisks in its place, and the agent can't use it.
    /// To keep such numbers, remove the category with `patch`.
    /// 
    /// Defaults to `AbaRoutingNumber`, `CreditCardNumber`, `IpAddress`, `PhoneNumber`, `SwiftCode`, 
    /// `UsBankAccountNumber`, `UsDriversLicenseNumber`, `UsIndividualTaxpayerIdentification`,
    /// `UsUkPassportNumber`, `UsSocialSecurityNumber`.
    /// 
    /// Shown in Agent Designer as "PII Redaction".
    public let enabledPiiCategories: JSONValue
    /// Where the agent stands in Maven's platform migrations, one field per migration.
    public let migrations: AgentMigrations
    /// Text shown to end users when the system encounters an error while generating a bot response message.
    /// 
    /// Omitted while `SYSTEM_FALLBACK_MESSAGE` is in `migrations.versionedEntityTypes`; read it through `getVersionedSettings`, naming an agent variant.
    public let systemFallbackMessage: String?
    /// Agent prompting settings.
    public let prompting: AgentPrompting
    /// The intelligent field whose value becomes each conversation's category.
    /// When set, its value replaces the category generated from `prompting.categoryGenerationPromptText`.
    /// An inactive field produces no values, so conversations get no category until it is activated.
    public let categoryIntelligentFieldId: EntityIdWithoutAgent?
    /// How the agent sounds on voice calls. It applies to the whole agent and every agent variant.
    public let voice: VoiceSettings
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        agentId: EntityId,
        name: String,
        createdAt: Date,
        updatedAt: Date? = nil,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        environment: AgentEnvironment,
        status: AgentStatus,
        defaultTimezone: String,
        enabledPiiCategories: JSONValue,
        migrations: AgentMigrations,
        systemFallbackMessage: String? = nil,
        prompting: AgentPrompting,
        categoryIntelligentFieldId: EntityIdWithoutAgent? = nil,
        voice: VoiceSettings,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.agentId = agentId
        self.name = name
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.environment = environment
        self.status = status
        self.defaultTimezone = defaultTimezone
        self.enabledPiiCategories = enabledPiiCategories
        self.migrations = migrations
        self.systemFallbackMessage = systemFallbackMessage
        self.prompting = prompting
        self.categoryIntelligentFieldId = categoryIntelligentFieldId
        self.voice = voice
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.agentId = try container.decode(EntityId.self, forKey: .agentId)
        self.name = try container.decode(String.self, forKey: .name)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decodeIfPresent(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.environment = try container.decode(AgentEnvironment.self, forKey: .environment)
        self.status = try container.decode(AgentStatus.self, forKey: .status)
        self.defaultTimezone = try container.decode(String.self, forKey: .defaultTimezone)
        self.enabledPiiCategories = try container.decode(JSONValue.self, forKey: .enabledPiiCategories)
        self.migrations = try container.decode(AgentMigrations.self, forKey: .migrations)
        self.systemFallbackMessage = try container.decodeIfPresent(String.self, forKey: .systemFallbackMessage)
        self.prompting = try container.decode(AgentPrompting.self, forKey: .prompting)
        self.categoryIntelligentFieldId = try container.decodeIfPresent(EntityIdWithoutAgent.self, forKey: .categoryIntelligentFieldId)
        self.voice = try container.decode(VoiceSettings.self, forKey: .voice)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.agentId, forKey: .agentId)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encodeIfPresent(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
        try container.encode(self.environment, forKey: .environment)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.defaultTimezone, forKey: .defaultTimezone)
        try container.encode(self.enabledPiiCategories, forKey: .enabledPiiCategories)
        try container.encode(self.migrations, forKey: .migrations)
        try container.encodeIfPresent(self.systemFallbackMessage, forKey: .systemFallbackMessage)
        try container.encode(self.prompting, forKey: .prompting)
        try container.encodeIfPresent(self.categoryIntelligentFieldId, forKey: .categoryIntelligentFieldId)
        try container.encode(self.voice, forKey: .voice)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case agentId
        case name
        case createdAt
        case updatedAt
        case createdBy
        case updatedBy
        case environment
        case status
        case defaultTimezone
        case enabledPiiCategories
        case migrations
        case systemFallbackMessage
        case prompting
        case categoryIntelligentFieldId
        case voice
    }
}