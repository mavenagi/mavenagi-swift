import Foundation

/// The outcome of one scenario in one run, in one of its suites.
public struct ScenarioResult: Codable, Hashable, Sendable {
    /// ID that uniquely identifies this result.
    public let scenarioResultId: EntityId
    /// The run this result belongs to.
    public let runId: EntityId
    /// The scenario this result is for. The scenario may have been deleted since.
    public let scenarioId: EntityId
    /// The suite the scenario ran in, which set up its conversation and whose app ran it.
    /// Missing on some older results. The suite may have been deleted since.
    public let suiteId: EntityId?
    /// The agent variant the scenario runs on. Absent when the agent's traffic rules choose.
    public let variantId: EntityId?
    /// The app user that the app running the scenario asks the agent as. This is an app user
    /// (type `USER`) of that app, not an agent user. Its `referenceId` is the `userId` to pass
    /// when asking, and the users API reads it.
    /// 
    /// Every result gets its own `SIMULATION` agent user when its scenario starts. That agent
    /// user has one app user per entry in the scenario's `userSetup`, or its suite's when the
    /// scenario sets none, with that entry's identifiers and data, and this app user. A `userSetup` entry for the app running the scenario sets up
    /// this app user itself. Absent until the scenario starts.
    /// 
    /// The app running the scenario can change only this app user, for example to add data,
    /// through the users API with `executionMode` `SIMULATION`. The agent user's other app users
    /// belong to other apps.
    public let userId: EntityId?
    /// Where the scenario is in its run.
    public let status: ScenarioResultStatus
    /// The conversations the scenario ran in, as the app running it reported. Empty until
    /// reported. A conversation may have been deleted since.
    public let conversationIds: [EntityId]
    /// Why the scenario passed or failed, or what went wrong for `ERROR`, as the app running it
    /// reported. Absent until reported.
    public let reason: String?
    /// Anything else the app running the scenario reports that has no field of its own.
    public let data: [String: JSONValue]
    /// When the result was created.
    public let createdAt: Date
    /// When the result was last updated.
    public let updatedAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        scenarioResultId: EntityId,
        runId: EntityId,
        scenarioId: EntityId,
        suiteId: EntityId? = nil,
        variantId: EntityId? = nil,
        userId: EntityId? = nil,
        status: ScenarioResultStatus,
        conversationIds: [EntityId],
        reason: String? = nil,
        data: [String: JSONValue],
        createdAt: Date,
        updatedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.scenarioResultId = scenarioResultId
        self.runId = runId
        self.scenarioId = scenarioId
        self.suiteId = suiteId
        self.variantId = variantId
        self.userId = userId
        self.status = status
        self.conversationIds = conversationIds
        self.reason = reason
        self.data = data
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.scenarioResultId = try container.decode(EntityId.self, forKey: .scenarioResultId)
        self.runId = try container.decode(EntityId.self, forKey: .runId)
        self.scenarioId = try container.decode(EntityId.self, forKey: .scenarioId)
        self.suiteId = try container.decodeIfPresent(EntityId.self, forKey: .suiteId)
        self.variantId = try container.decodeIfPresent(EntityId.self, forKey: .variantId)
        self.userId = try container.decodeIfPresent(EntityId.self, forKey: .userId)
        self.status = try container.decode(ScenarioResultStatus.self, forKey: .status)
        self.conversationIds = try container.decode([EntityId].self, forKey: .conversationIds)
        self.reason = try container.decodeIfPresent(String.self, forKey: .reason)
        self.data = try container.decode([String: JSONValue].self, forKey: .data)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.scenarioResultId, forKey: .scenarioResultId)
        try container.encode(self.runId, forKey: .runId)
        try container.encode(self.scenarioId, forKey: .scenarioId)
        try container.encodeIfPresent(self.suiteId, forKey: .suiteId)
        try container.encodeIfPresent(self.variantId, forKey: .variantId)
        try container.encodeIfPresent(self.userId, forKey: .userId)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.conversationIds, forKey: .conversationIds)
        try container.encodeIfPresent(self.reason, forKey: .reason)
        try container.encode(self.data, forKey: .data)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case scenarioResultId
        case runId
        case scenarioId
        case suiteId
        case variantId
        case userId
        case status
        case conversationIds
        case reason
        case data
        case createdAt
        case updatedAt
    }
}