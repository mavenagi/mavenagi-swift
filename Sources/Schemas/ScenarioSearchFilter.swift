import Foundation

/// Filters combine with AND: a scenario must match every filter given. Within one filter, a
/// scenario matches if it matches any of the listed values. An empty list is the same as
/// omitting the filter.
public struct ScenarioSearchFilter: Codable, Hashable, Sendable {
    /// Only return scenarios in any of these suites. At most 50.
    public let suiteIds: [EntityIdWithoutAgent]?
    /// Only return scenarios owned by any of these apps. At most 50.
    public let appIds: [String]?
    /// Only return scenarios whose name contains this text. Case is ignored for the letters A
    /// to Z only, so `réclamation` does not match `RÉCLAMATION`. At most 255 characters. A
    /// blank value is the same as omitting the filter.
    public let name: String?
    /// Only return scenarios with any of these statuses. Defaults to `ACTIVE` and
    /// `INACTIVE`. `DELETED` can't be searched for.
    public let status: [ScenarioStatus]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        suiteIds: [EntityIdWithoutAgent]? = nil,
        appIds: [String]? = nil,
        name: String? = nil,
        status: [ScenarioStatus]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.suiteIds = suiteIds
        self.appIds = appIds
        self.name = name
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.suiteIds = try container.decodeIfPresent([EntityIdWithoutAgent].self, forKey: .suiteIds)
        self.appIds = try container.decodeIfPresent([String].self, forKey: .appIds)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.status = try container.decodeIfPresent([ScenarioStatus].self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.suiteIds, forKey: .suiteIds)
        try container.encodeIfPresent(self.appIds, forKey: .appIds)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case suiteIds
        case appIds
        case name
        case status
    }
}