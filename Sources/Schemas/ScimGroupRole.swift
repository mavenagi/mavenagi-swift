import Foundation

/// The role a directory group's members get.
public struct ScimGroupRole: Codable, Hashable, Sendable {
    /// The group's display name in the directory, trimmed, as it was set. It matches the directory's group
    /// whatever its case.
    public let groupName: String
    /// The role the group's members get. Deprecated with `MemberRole`, which has no replacement yet; keep using
    /// it until then.
    public let role: MemberRole
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        groupName: String,
        role: MemberRole,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.groupName = groupName
        self.role = role
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.groupName = try container.decode(String.self, forKey: .groupName)
        self.role = try container.decode(MemberRole.self, forKey: .role)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.groupName, forKey: .groupName)
        try container.encode(self.role, forKey: .role)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case groupName
        case role
    }
}