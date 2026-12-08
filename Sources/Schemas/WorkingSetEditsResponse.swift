import Foundation

public struct WorkingSetEditsResponse: Codable, Hashable, Sendable {
    /// The page being returned, starts at 0
    public let number: Int
    /// The number of elements in this page
    public let size: Int
    /// The total number of elements in the collection
    public let totalElements: Int64
    /// The total number of pages in the collection
    public let totalPages: Int
    /// The unique identifier of the agent variant.
    public let variantId: EntityId
    /// The variant's `workingSetRevision`, read before the edits. It covers the whole working set, not just this page or filter. Pass it as `expectedWorkingSetRevision` to discard or commit only if nothing was staged since.
    public let workingSetRevision: Int64
    /// A list of working set edits associated with the specified agent variant.
    public let data: [EntityEdit]
    /// The versioned agent settings staged, not paged. Absent when `entityType` is given.
    public let agentSettingEdits: AgentSettingEdits?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        number: Int,
        size: Int,
        totalElements: Int64,
        totalPages: Int,
        variantId: EntityId,
        workingSetRevision: Int64,
        data: [EntityEdit],
        agentSettingEdits: AgentSettingEdits? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.number = number
        self.size = size
        self.totalElements = totalElements
        self.totalPages = totalPages
        self.variantId = variantId
        self.workingSetRevision = workingSetRevision
        self.data = data
        self.agentSettingEdits = agentSettingEdits
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.number = try container.decode(Int.self, forKey: .number)
        self.size = try container.decode(Int.self, forKey: .size)
        self.totalElements = try container.decode(Int64.self, forKey: .totalElements)
        self.totalPages = try container.decode(Int.self, forKey: .totalPages)
        self.variantId = try container.decode(EntityId.self, forKey: .variantId)
        self.workingSetRevision = try container.decode(Int64.self, forKey: .workingSetRevision)
        self.data = try container.decode([EntityEdit].self, forKey: .data)
        self.agentSettingEdits = try container.decodeIfPresent(AgentSettingEdits.self, forKey: .agentSettingEdits)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.number, forKey: .number)
        try container.encode(self.size, forKey: .size)
        try container.encode(self.totalElements, forKey: .totalElements)
        try container.encode(self.totalPages, forKey: .totalPages)
        try container.encode(self.variantId, forKey: .variantId)
        try container.encode(self.workingSetRevision, forKey: .workingSetRevision)
        try container.encode(self.data, forKey: .data)
        try container.encodeIfPresent(self.agentSettingEdits, forKey: .agentSettingEdits)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case number
        case size
        case totalElements
        case totalPages
        case variantId
        case workingSetRevision
        case data
        case agentSettingEdits
    }
}