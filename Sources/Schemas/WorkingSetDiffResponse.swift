import Foundation

/// What committing an agent variant's working set would change in its snapshot.
public struct WorkingSetDiffResponse: Codable, Hashable, Sendable {
    /// The variant whose working set is diffed.
    public let variantId: EntityId
    /// The variant's `workingSetRevision`, read before the diff. Pass it as `expectedWorkingSetRevision` to discard or commit only if nothing was staged since.
    public let workingSetRevision: Int64
    /// What the working set changes in the variant's snapshot.
    public let differences: AgentVariantDiff
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        variantId: EntityId,
        workingSetRevision: Int64,
        differences: AgentVariantDiff,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.variantId = variantId
        self.workingSetRevision = workingSetRevision
        self.differences = differences
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.variantId = try container.decode(EntityId.self, forKey: .variantId)
        self.workingSetRevision = try container.decode(Int64.self, forKey: .workingSetRevision)
        self.differences = try container.decode(AgentVariantDiff.self, forKey: .differences)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.variantId, forKey: .variantId)
        try container.encode(self.workingSetRevision, forKey: .workingSetRevision)
        try container.encode(self.differences, forKey: .differences)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case variantId
        case workingSetRevision
        case differences
    }
}