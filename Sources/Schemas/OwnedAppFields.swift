import Foundation

/// What only the organization that owns an app sees about it.
public struct OwnedAppFields: Codable, Hashable, Sendable {
    /// The Maven API permissions the app gets: its Functions when they run, and an app with a hosted
    /// deployment when it calls the API.
    public let requestedPermissions: [String]
    /// The number of agents the app is installed on.
    public let installCount: Int
    /// How Maven hosts the app's code. `NONE` for an app whose code runs as Functions, which includes
    /// every app made through the apps API. The other values are apps with a hosted deployment, made in
    /// App Studio. Read-only.
    public let deploymentType: DeploymentType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        requestedPermissions: [String],
        installCount: Int,
        deploymentType: DeploymentType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.requestedPermissions = requestedPermissions
        self.installCount = installCount
        self.deploymentType = deploymentType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.requestedPermissions = try container.decode([String].self, forKey: .requestedPermissions)
        self.installCount = try container.decode(Int.self, forKey: .installCount)
        self.deploymentType = try container.decode(DeploymentType.self, forKey: .deploymentType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.requestedPermissions, forKey: .requestedPermissions)
        try container.encode(self.installCount, forKey: .installCount)
        try container.encode(self.deploymentType, forKey: .deploymentType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case requestedPermissions
        case installCount
        case deploymentType
    }
}