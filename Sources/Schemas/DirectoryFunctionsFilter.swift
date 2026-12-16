import Foundation

/// Narrows the Functions a directory Function search returns. Fields combine with AND, and list
/// fields match any of their values.
public struct DirectoryFunctionsFilter: Codable, Hashable, Sendable {
    /// Matches part of the Function's ID (`functionId.referenceId`), case-insensitive. Functions have no name or description to search.
    public let search: String?
    /// Only return Functions of these apps.
    public let appIds: [String]?
    /// Only return Functions of these types. A Function created before function types existed has
    /// no `functionType` and matches none of them.
    public let functionTypes: [FunctionType]?
    /// Only return Functions of apps that are installed on the agent, or only those of apps that
    /// are not. Omit to return both.
    public let installed: AppInstalled?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        search: String? = nil,
        appIds: [String]? = nil,
        functionTypes: [FunctionType]? = nil,
        installed: AppInstalled? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.search = search
        self.appIds = appIds
        self.functionTypes = functionTypes
        self.installed = installed
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.search = try container.decodeIfPresent(String.self, forKey: .search)
        self.appIds = try container.decodeIfPresent([String].self, forKey: .appIds)
        self.functionTypes = try container.decodeIfPresent([FunctionType].self, forKey: .functionTypes)
        self.installed = try container.decodeIfPresent(AppInstalled.self, forKey: .installed)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.search, forKey: .search)
        try container.encodeIfPresent(self.appIds, forKey: .appIds)
        try container.encodeIfPresent(self.functionTypes, forKey: .functionTypes)
        try container.encodeIfPresent(self.installed, forKey: .installed)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case search
        case appIds
        case functionTypes
        case installed
    }
}