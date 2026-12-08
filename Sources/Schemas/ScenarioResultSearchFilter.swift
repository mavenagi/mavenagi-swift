import Foundation

/// Filters combine with AND: a result must match every filter given. Within one filter, a
/// result matches if it matches any of the listed values. An empty list is the same as
/// omitting the filter.
public struct ScenarioResultSearchFilter: Codable, Hashable, Sendable {
    /// Only return the results of any of these runs. At most 50.
    public let runIds: [EntityIdWithoutAgent]?
    /// Only return the results for any of these scenarios, across every run. At most 50.
    public let scenarioIds: [EntityIdWithoutAgent]?
    /// Only return the results run in any of these suites, across every run. At most 50.
    public let suiteIds: [EntityIdWithoutAgent]?
    /// Only return results with any of these statuses.
    public let status: [ScenarioResultStatus]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        runIds: [EntityIdWithoutAgent]? = nil,
        scenarioIds: [EntityIdWithoutAgent]? = nil,
        suiteIds: [EntityIdWithoutAgent]? = nil,
        status: [ScenarioResultStatus]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.runIds = runIds
        self.scenarioIds = scenarioIds
        self.suiteIds = suiteIds
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.runIds = try container.decodeIfPresent([EntityIdWithoutAgent].self, forKey: .runIds)
        self.scenarioIds = try container.decodeIfPresent([EntityIdWithoutAgent].self, forKey: .scenarioIds)
        self.suiteIds = try container.decodeIfPresent([EntityIdWithoutAgent].self, forKey: .suiteIds)
        self.status = try container.decodeIfPresent([ScenarioResultStatus].self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.runIds, forKey: .runIds)
        try container.encodeIfPresent(self.scenarioIds, forKey: .scenarioIds)
        try container.encodeIfPresent(self.suiteIds, forKey: .suiteIds)
        try container.encodeIfPresent(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case runIds
        case scenarioIds
        case suiteIds
        case status
    }
}