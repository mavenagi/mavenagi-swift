import Foundation

/// Diagnostic detail about a single staged edit in an agent variant's working set.
/// Informational only.
public struct VariantDebugInfo: Codable, Hashable, Sendable {
    /// Version of the entity this edit staged.
    public let version: Int64
    /// The version this edit succeeded, establishing edit-history order. Absent when this edit
    /// has no predecessor -- a create. `nullable` would generate a required-but-nullable field,
    /// and the platform omits the key rather than sending null, so every create would fail
    /// deserialization.
    public let parentVersion: Int64?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        version: Int64,
        parentVersion: Int64? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.version = version
        self.parentVersion = parentVersion
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.version = try container.decode(Int64.self, forKey: .version)
        self.parentVersion = try container.decodeIfPresent(Int64.self, forKey: .parentVersion)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.version, forKey: .version)
        try container.encodeIfPresent(self.parentVersion, forKey: .parentVersion)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case version
        case parentVersion
    }
}