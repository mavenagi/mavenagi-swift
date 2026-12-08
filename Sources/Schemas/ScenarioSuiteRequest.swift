import Foundation

public struct ScenarioSuiteRequest: Codable, Hashable, Sendable {
    /// ID that uniquely identifies this suite within the app that owns it.
    public let suiteId: EntityIdBase
    /// The App ID of the app that owns the suite and runs its scenarios: `magi` to have Maven run
    /// them. If not provided, the ID of the calling app will be used.
    public let appId: String?
    /// The suite's display name.
    public let name: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        suiteId: EntityIdBase,
        appId: String? = nil,
        name: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.suiteId = suiteId
        self.appId = appId
        self.name = name
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.suiteId = try container.decode(EntityIdBase.self, forKey: .suiteId)
        self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
        self.name = try container.decode(String.self, forKey: .name)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.suiteId, forKey: .suiteId)
        try container.encodeIfPresent(self.appId, forKey: .appId)
        try container.encode(self.name, forKey: .name)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case suiteId
        case appId
        case name
    }
}