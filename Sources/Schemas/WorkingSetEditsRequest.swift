import Foundation

public struct WorkingSetEditsRequest: Codable, Hashable, Sendable {
    /// Page number to return, defaults to 0
    public let page: Int?
    /// The size of the page to return, defaults to 20. Max 1000.
    public let size: Int?
    /// Whether to sort descending, defaults to true
    public let sortDesc: Bool?
    /// The App ID of the agent variant to get. If not provided, the ID of the calling app will be used.
    public let appId: String?
    /// List only the staged edits of this entity type, `INTELLIGENT_FIELD` or `CHARTER`; any other type is rejected with a 400. Paging and totals then count only that type, and `agentSettingEdits` is absent. If not provided, edits of every type are listed together.
    public let entityType: EntityType?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        page: Int? = nil,
        size: Int? = nil,
        sortDesc: Bool? = nil,
        appId: String? = nil,
        entityType: EntityType? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.page = page
        self.size = size
        self.sortDesc = sortDesc
        self.appId = appId
        self.entityType = entityType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.page = try container.decodeIfPresent(Int.self, forKey: .page)
        self.size = try container.decodeIfPresent(Int.self, forKey: .size)
        self.sortDesc = try container.decodeIfPresent(Bool.self, forKey: .sortDesc)
        self.appId = try container.decodeIfPresent(String.self, forKey: .appId)
        self.entityType = try container.decodeIfPresent(EntityType.self, forKey: .entityType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.page, forKey: .page)
        try container.encodeIfPresent(self.size, forKey: .size)
        try container.encodeIfPresent(self.sortDesc, forKey: .sortDesc)
        try container.encodeIfPresent(self.appId, forKey: .appId)
        try container.encodeIfPresent(self.entityType, forKey: .entityType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case page
        case size
        case sortDesc
        case appId
        case entityType
    }
}