import Foundation

/// The versioned agent settings staged in an agent variant's working set.
public struct AgentSettingEdits: Codable, Hashable, Sendable {
    /// The value staged for each setting staged to hold one. A setting not staged, or staged to be cleared, is absent.
    public let staged: VersionedAgentSettings
    /// The settings staged to be cleared.
    public let cleared: JSONValue
    /// Diagnostic detail about each staged setting's edit, cleared ones included, keyed by setting. Informational only.
    public let debugInfo: [AgentSettingName: VariantDebugInfo]
    /// When this variant last staged each setting, cleared ones included, keyed by setting. Staging the version already staged doesn't move it.
    public let updatedAt: [AgentSettingName: Date]
    /// Who last staged each setting in this variant, cleared ones included, keyed by setting. This is the same staging that `updatedAt` dates. A setting with no one recorded is absent. Shown in Agent Designer as "Editor".
    public let updatedBy: [AgentSettingName: ChangeAuthor]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        staged: VersionedAgentSettings,
        cleared: JSONValue,
        debugInfo: [AgentSettingName: VariantDebugInfo],
        updatedAt: [AgentSettingName: Date],
        updatedBy: [AgentSettingName: ChangeAuthor]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.staged = staged
        self.cleared = cleared
        self.debugInfo = debugInfo
        self.updatedAt = updatedAt
        self.updatedBy = updatedBy
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.staged = try container.decode(VersionedAgentSettings.self, forKey: .staged)
        self.cleared = try container.decode(JSONValue.self, forKey: .cleared)
        self.debugInfo = try container.decode([AgentSettingName: VariantDebugInfo].self, forKey: .debugInfo)
        self.updatedAt = try container.decode([AgentSettingName: Date].self, forKey: .updatedAt)
        self.updatedBy = try container.decodeIfPresent([AgentSettingName: ChangeAuthor].self, forKey: .updatedBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.staged, forKey: .staged)
        try container.encode(self.cleared, forKey: .cleared)
        try container.encode(self.debugInfo, forKey: .debugInfo)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case staged
        case cleared
        case debugInfo
        case updatedAt
        case updatedBy
    }
}