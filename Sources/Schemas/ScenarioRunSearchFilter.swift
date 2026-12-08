import Foundation

/// Filters combine with AND: a run must match every filter given. Within one filter, a run
/// matches if it matches any of the listed values. An empty list is the same as omitting the
/// filter.
public struct ScenarioRunSearchFilter: Codable, Hashable, Sendable {
    /// Only return runs started from any of these suites. At most 50.
    public let suiteIds: [EntityIdWithoutAgent]?
    /// Only return runs with a result for any of these scenarios. At most 50.
    public let scenarioIds: [EntityIdWithoutAgent]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        suiteIds: [EntityIdWithoutAgent]? = nil,
        scenarioIds: [EntityIdWithoutAgent]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.suiteIds = suiteIds
        self.scenarioIds = scenarioIds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.suiteIds = try container.decodeIfPresent([EntityIdWithoutAgent].self, forKey: .suiteIds)
        self.scenarioIds = try container.decodeIfPresent([EntityIdWithoutAgent].self, forKey: .scenarioIds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.suiteIds, forKey: .suiteIds)
        try container.encodeIfPresent(self.scenarioIds, forKey: .scenarioIds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case suiteIds
        case scenarioIds
    }
}