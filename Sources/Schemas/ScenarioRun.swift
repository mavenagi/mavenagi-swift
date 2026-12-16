import Foundation

/// One run of a set of scenarios.
public struct ScenarioRun: Codable, Hashable, Sendable {
    /// ID that uniquely identifies this run.
    public let runId: EntityId
    /// The suites the run named.
    public let suiteIds: [EntityId]
    /// What the run is for.
    public let description: String?
    /// The agent variant the scenarios run on. Absent when the agent's traffic rules choose.
    public let variantId: EntityId?
    /// COMPLETED once every result is finished or the deadline has passed, or CANCELLED if the run was cancelled first.
    public let status: ScenarioRunStatus
    /// How many of the run's results are in each status.
    public let counts: ScenarioRunCounts
    /// When results still open become TIMED_OUT.
    public let deadlineAt: Date
    /// When the run completed or was cancelled.
    public let completedAt: Date?
    /// A few sentences on how the run went, written by Maven from its results shortly after it
    /// completes. Absent while the run is open, for a few seconds after it completes, and when
    /// it could not be written. A cancelled run, and a run that completed at its deadline
    /// without finishing its workflow, never gets one.
    public let summary: String?
    /// When the run was created.
    public let createdAt: Date
    /// When the run was last updated.
    public let updatedAt: Date
    /// Who started the run. `mavenUserId` names the person when an app started it for someone
    /// signed in to Maven, such as a person in Agent Designer; `actingAppId` names the app. Absent
    /// when no one was recorded.
    public let createdBy: ChangeAuthor?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        runId: EntityId,
        suiteIds: [EntityId],
        description: String? = nil,
        variantId: EntityId? = nil,
        status: ScenarioRunStatus,
        counts: ScenarioRunCounts,
        deadlineAt: Date,
        completedAt: Date? = nil,
        summary: String? = nil,
        createdAt: Date,
        updatedAt: Date,
        createdBy: ChangeAuthor? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.runId = runId
        self.suiteIds = suiteIds
        self.description = description
        self.variantId = variantId
        self.status = status
        self.counts = counts
        self.deadlineAt = deadlineAt
        self.completedAt = completedAt
        self.summary = summary
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.createdBy = createdBy
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.runId = try container.decode(EntityId.self, forKey: .runId)
        self.suiteIds = try container.decode([EntityId].self, forKey: .suiteIds)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.variantId = try container.decodeIfPresent(EntityId.self, forKey: .variantId)
        self.status = try container.decode(ScenarioRunStatus.self, forKey: .status)
        self.counts = try container.decode(ScenarioRunCounts.self, forKey: .counts)
        self.deadlineAt = try container.decode(Date.self, forKey: .deadlineAt)
        self.completedAt = try container.decodeIfPresent(Date.self, forKey: .completedAt)
        self.summary = try container.decodeIfPresent(String.self, forKey: .summary)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.createdBy = try container.decodeIfPresent(ChangeAuthor.self, forKey: .createdBy)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.runId, forKey: .runId)
        try container.encode(self.suiteIds, forKey: .suiteIds)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.variantId, forKey: .variantId)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.counts, forKey: .counts)
        try container.encode(self.deadlineAt, forKey: .deadlineAt)
        try container.encodeIfPresent(self.completedAt, forKey: .completedAt)
        try container.encodeIfPresent(self.summary, forKey: .summary)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.createdBy, forKey: .createdBy)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case runId
        case suiteIds
        case description
        case variantId
        case status
        case counts
        case deadlineAt
        case completedAt
        case summary
        case createdAt
        case updatedAt
        case createdBy
    }
}