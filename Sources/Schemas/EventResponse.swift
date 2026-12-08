import Foundation

public enum EventResponse: Codable, Hashable, Sendable {
    case systemEvent(SystemEvent)
    case userEvent(UserEvent)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .eventType)
        switch discriminant {
        case "systemEvent":
            self = .systemEvent(try SystemEvent(from: decoder))
        case "userEvent":
            self = .userEvent(try UserEvent(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        switch self {
        case .systemEvent(let data):
            try data.encode(to: encoder)
        case .userEvent(let data):
            try data.encode(to: encoder)
        }
    }

    public struct UserEvent: Codable, Hashable, Sendable {
        public let eventType: String = "userEvent"
        public let timestamp: Date?
        public let references: JSONValue?
        public let sourceInfo: SourceInfo?
        public let sessionInfo: SessionInfo?
        public let contextInfo: ContextInfo?
        /// Whether the event happened on live data or in a simulation. Defaults to `LIVE` when
        /// creating an event, and is always set on a returned event. Creating a `SIMULATION` event
        /// requires the `create:simulations` permission.
        public let executionMode: ExecutionMode?
        /// The unique ID of the event. `leveledId` carries the same ID with its level.
        public let id: EntityId
        /// The unique ID of the event, with the level it lives at, always `AGENT`: a user event
        /// belongs to an agent. Set on every event a search, get, or create returns; event hooks
        /// don't carry it yet.
        public let leveledId: LeveledEntityId?
        /// The date and time the event was created
        public let createdAt: Date?
        /// Who recorded the event: the caller of `events.create`, or of `conversation.createFeedback` for
        /// feedback Maven also records as an event. That is the person an app acted for when they were
        /// signed in to Maven, or the app itself when it acted for no one. It is not the user the event is
        /// about, which is `userInfo`. A developer app's `eventCreatedOrUpdated` hook doesn't receive it.
        /// Absent when no one was recorded.
        public let createdBy: ChangeAuthor?
        /// The name of the event. Shown in Agent Designer as "Event type".
        public let eventName: UserEventName
        /// Information about the user who triggered the event
        public let userInfo: EventUserInfo
        /// Any rating carried by the event. A `BUTTON_CLICKED` thumbs up or down sets a single entry
        /// with `thumbUp` true or false.
        public let feedbackInfo: [FeedbackInfo]?
        /// Information about any CSAT survey associated with the event
        public let csatInfo: CsatInfo?
        /// Information about the page on which the event occurred
        public let pageInfo: PageInfo?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            timestamp: Date? = nil,
            references: JSONValue? = nil,
            sourceInfo: SourceInfo? = nil,
            sessionInfo: SessionInfo? = nil,
            contextInfo: ContextInfo? = nil,
            executionMode: ExecutionMode? = nil,
            id: EntityId,
            leveledId: LeveledEntityId? = nil,
            createdAt: Date? = nil,
            createdBy: ChangeAuthor? = nil,
            eventName: UserEventName,
            userInfo: EventUserInfo,
            feedbackInfo: [FeedbackInfo]? = nil,
            csatInfo: CsatInfo? = nil,
            pageInfo: PageInfo? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.timestamp = timestamp
            self.references = references
            self.sourceInfo = sourceInfo
            self.sessionInfo = sessionInfo
            self.contextInfo = contextInfo
            self.executionMode = executionMode
            self.id = id
            self.leveledId = leveledId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.eventName = eventName
            self.userInfo = userInfo
            self.feedbackInfo = feedbackInfo
            self.csatInfo = csatInfo
            self.pageInfo = pageInfo
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.timestamp = try container.decodeIfPresent(Date.self, forKey: .timestamp)
            self.references = try container.decodeIfPresent(JSONValue.self, forKey: .references)
            self.sourceInfo = try container.decodeIfPresent(SourceInfo.self, forKey: .sourceInfo)
            self.sessionInfo = try container.decodeIfPresent(SessionInfo.self, forKey: .sessionInfo)
            self.contextInfo = try container.decodeIfPresent(ContextInfo.self, forKey: .contextInfo)
            self.executionMode = try container.decodeIfPresent(ExecutionMode.self, forKey: .executionMode)
            self.id = try container.decode(EntityId.self, forKey: .id)
            self.leveledId = try container.decodeIfPresent(LeveledEntityId.self, forKey: .leveledId)
            self.createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt)
            self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
            self.eventName = try container.decode(UserEventName.self, forKey: .eventName)
            self.userInfo = try container.decode(EventUserInfo.self, forKey: .userInfo)
            self.feedbackInfo = try container.decodeIfPresent([FeedbackInfo].self, forKey: .feedbackInfo)
            self.csatInfo = try container.decodeIfPresent(CsatInfo.self, forKey: .csatInfo)
            self.pageInfo = try container.decodeIfPresent(PageInfo.self, forKey: .pageInfo)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.eventType, forKey: .eventType)
            try container.encodeIfPresent(self.timestamp, forKey: .timestamp)
            try container.encodeIfPresent(self.references, forKey: .references)
            try container.encodeIfPresent(self.sourceInfo, forKey: .sourceInfo)
            try container.encodeIfPresent(self.sessionInfo, forKey: .sessionInfo)
            try container.encodeIfPresent(self.contextInfo, forKey: .contextInfo)
            try container.encodeIfPresent(self.executionMode, forKey: .executionMode)
            try container.encode(self.id, forKey: .id)
            try container.encodeIfPresent(self.leveledId, forKey: .leveledId)
            try container.encodeIfPresent(self.createdAt, forKey: .createdAt)
            try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
            try container.encode(self.eventName, forKey: .eventName)
            try container.encode(self.userInfo, forKey: .userInfo)
            try container.encodeIfPresent(self.feedbackInfo, forKey: .feedbackInfo)
            try container.encodeIfPresent(self.csatInfo, forKey: .csatInfo)
            try container.encodeIfPresent(self.pageInfo, forKey: .pageInfo)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case eventType
            case timestamp
            case references
            case sourceInfo
            case sessionInfo
            case contextInfo
            case executionMode
            case id
            case leveledId
            case createdAt
            case createdBy
            case eventName
            case userInfo
            case feedbackInfo
            case csatInfo
            case pageInfo
        }
    }

    public struct SystemEvent: Codable, Hashable, Sendable {
        public let eventType: String = "systemEvent"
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
            try container.encode(self.eventType, forKey: .eventType)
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
            case eventType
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

    enum CodingKeys: String, CodingKey, CaseIterable {
        case eventType
    }
}