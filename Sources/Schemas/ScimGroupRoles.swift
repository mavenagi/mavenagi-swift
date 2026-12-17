import Foundation

/// Which directory groups give which role.
public struct ScimGroupRoles: Codable, Hashable, Sendable {
    public let groupRoles: [ScimGroupRole]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        groupRoles: [ScimGroupRole],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.groupRoles = groupRoles
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.groupRoles = try container.decode([ScimGroupRole].self, forKey: .groupRoles)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.groupRoles, forKey: .groupRoles)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case groupRoles
    }
}