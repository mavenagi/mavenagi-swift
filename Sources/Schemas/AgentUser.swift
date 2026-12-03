import Foundation

public struct AgentUser: Codable, Hashable, Sendable {
    /// The ID of the agent user.
    public let id: String
    /// The date and time the agent user was created
    public let createdAt: Date
    /// The date and time the agent user was last updated
    public let updatedAt: Date
    /// Who created the agent user: the caller of the first request that named one of its app users,
    /// either `users.createOrUpdate` or, for an anonymous user, a conversation, event, or feedback
    /// request naming a user Maven didn't know yet. Absent when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Who last changed the agent user, as `updatedAt` dates it. A `users.createOrUpdate` that
    /// identifies a user who was anonymous changes it; a change to an app user's data or identifiers
    /// doesn't.
    /// Absent when no one was recorded.
    public let updatedBy: ChangeAuthor?
    /// All identifiers for the agent user. This is a merged set of identifiers from the app created users.
    public let identifiers: JSONValue
    /// A name for the agent user, if one can be determined.
    /// The value is derived from the user data provided by individual apps - specifically data fields keyed by `name`, `first_name` or `firstName`.
    public let defaultName: String?
    /// App created users that are associated with this agent user.
    /// If two apps create users with the same identifying properties, they will be merged into a single agent user.
    public let users: [AppUserSummary]
    /// Latest successful values of the agent user's intelligent fields.
    public let intelligentFieldValues: [IntelligentFieldValueResponse]?
    /// The execution mode the agent user lives in. Its app users all share it.
    public let executionMode: ExecutionMode
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        createdAt: Date,
        updatedAt: Date,
        createdBy: ChangeAuthor? = nil,
        updatedBy: ChangeAuthor? = nil,
        identifiers: JSONValue,
        defaultName: String? = nil,
        users: [AppUserSummary],
        intelligentFieldValues: [IntelligentFieldValueResponse]? = nil,
        executionMode: ExecutionMode,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.updatedBy = updatedBy
        self.identifiers = identifiers
        self.defaultName = defaultName
        self.users = users
        self.intelligentFieldValues = intelligentFieldValues
        self.executionMode = executionMode
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.updatedBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .updatedBy)
        self.identifiers = try container.decode(JSONValue.self, forKey: .identifiers)
        self.defaultName = try container.decodeIfPresent(String.self, forKey: .defaultName)
        self.users = try container.decode([AppUserSummary].self, forKey: .users)
        self.intelligentFieldValues = try container.decodeIfPresent([IntelligentFieldValueResponse].self, forKey: .intelligentFieldValues)
        self.executionMode = try container.decode(ExecutionMode.self, forKey: .executionMode)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
        try container.encodeIfPresent(self.updatedBy, forKey: .updatedBy)
        try container.encode(self.identifiers, forKey: .identifiers)
        try container.encodeIfPresent(self.defaultName, forKey: .defaultName)
        try container.encode(self.users, forKey: .users)
        try container.encodeIfPresent(self.intelligentFieldValues, forKey: .intelligentFieldValues)
        try container.encode(self.executionMode, forKey: .executionMode)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case createdAt
        case updatedAt
        case createdBy
        case updatedBy
        case identifiers
        case defaultName
        case users
        case intelligentFieldValues
        case executionMode
    }
}