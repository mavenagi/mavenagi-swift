import Foundation

public struct SystemEvent: Codable, Hashable, Sendable {
    /// The name of the event
    public let eventName: SystemEventName
    public let timestamp: Date?
    public let references: JSONValue?
    public let sourceInfo: SourceInfo?
    public let sessionInfo: SessionInfo?
    public let contextInfo: ContextInfo?
    /// Whether the event happened on live data or in a simulation. Defaults to `LIVE` when
    /// creating an event, and is always set on a returned event. Creating a `SIMULATION` event
    /// requires the `create:simulations` permission.
    public let executionMode: ExecutionMode?
    /// The unique ID of the event. Use `leveledId`. An organization's own event, which belongs to
    /// none of its agents, has none.
    public let id: EntityId?
    /// The unique ID of the event, with the level it lives at: `AGENT`, or `ORGANIZATION` for an
    /// organization's own event, which only a search or get made without an agent returns. Set on
    /// every event a search, get, or create returns; event hooks don't carry it yet.
    public let leveledId: LeveledEntityId?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        eventName: SystemEventName,
        timestamp: Date? = nil,
        references: JSONValue? = nil,
        sourceInfo: SourceInfo? = nil,
        sessionInfo: SessionInfo? = nil,
        contextInfo: ContextInfo? = nil,
        executionMode: ExecutionMode? = nil,
        id: EntityId? = nil,
        leveledId: LeveledEntityId? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.eventName = eventName
        self.timestamp = timestamp
        self.references = references
        self.sourceInfo = sourceInfo
        self.sessionInfo = sessionInfo
        self.contextInfo = contextInfo
        self.executionMode = executionMode
        self.id = id
        self.leveledId = leveledId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.eventName = try container.decode(SystemEventName.self, forKey: .eventName)
        self.timestamp = try container.decodeIfPresent(Date.self, forKey: .timestamp)
        self.references = try container.decodeIfPresent(JSONValue.self, forKey: .references)
        self.sourceInfo = try container.decodeIfPresent(SourceInfo.self, forKey: .sourceInfo)
        self.sessionInfo = try container.decodeIfPresent(SessionInfo.self, forKey: .sessionInfo)
        self.contextInfo = try container.decodeIfPresent(ContextInfo.self, forKey: .contextInfo)
        self.executionMode = try container.decodeIfPresent(ExecutionMode.self, forKey: .executionMode)
        self.id = try container.decodeIfPresent(EntityId.self, forKey: .id)
        self.leveledId = try container.decodeIfPresent(LeveledEntityId.self, forKey: .leveledId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.eventName, forKey: .eventName)
        try container.encodeIfPresent(self.timestamp, forKey: .timestamp)
        try container.encodeIfPresent(self.references, forKey: .references)
        try container.encodeIfPresent(self.sourceInfo, forKey: .sourceInfo)
        try container.encodeIfPresent(self.sessionInfo, forKey: .sessionInfo)
        try container.encodeIfPresent(self.contextInfo, forKey: .contextInfo)
        try container.encodeIfPresent(self.executionMode, forKey: .executionMode)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.leveledId, forKey: .leveledId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case eventName
        case timestamp
        case references
        case sourceInfo
        case sessionInfo
        case contextInfo
        case executionMode
        case id
        case leveledId
    }
}