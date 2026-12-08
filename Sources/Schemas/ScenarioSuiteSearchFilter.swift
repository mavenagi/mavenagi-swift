import Foundation

/// An empty list is the same as omitting the filter.
public struct ScenarioSuiteSearchFilter: Codable, Hashable, Sendable {
    /// Only return suites owned by any of these apps. At most 50.
    public let appIds: [String]?
    /// Only return suites with any of these statuses. Defaults to `ACTIVE` and `INACTIVE`.
    /// `DELETED` can't be searched for.
    public let status: [ScenarioStatus]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        appIds: [String]? = nil,
        status: [ScenarioStatus]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.appIds = appIds
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appIds = try container.decodeIfPresent([String].self, forKey: .appIds)
        self.status = try container.decodeIfPresent([ScenarioStatus].self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.appIds, forKey: .appIds)
        try container.encodeIfPresent(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case appIds
        case status
    }
}