import Foundation

/// Whether a capability's Function has a newer published version, and what adopting it changes.
public struct CapabilityUpgradeCheck: Codable, Hashable, Sendable {
    /// The Function version the capability runs. Absent when it is unbound.
    public let functionBinding: FunctionVersionBinding?
    /// The Function's published version, in the shape `functionBinding` takes, so adopting it is
    /// a patch with this value. Absent when the capability is unbound, its Function has been
    /// deleted, or the Function has no published version.
    public let publishedVersion: FunctionVersionBinding?
    /// Whether `publishedVersion` was created after the version in `functionBinding`.
    public let upgradeAvailable: Bool
    /// How the parameters `publishedVersion` declares differ from the ones the bound version
    /// declares. Set when `upgradeAvailable` is true.
    public let parameterChanges: FunctionParameterChanges?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        functionBinding: FunctionVersionBinding? = nil,
        publishedVersion: FunctionVersionBinding? = nil,
        upgradeAvailable: Bool,
        parameterChanges: FunctionParameterChanges? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.functionBinding = functionBinding
        self.publishedVersion = publishedVersion
        self.upgradeAvailable = upgradeAvailable
        self.parameterChanges = parameterChanges
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.functionBinding = try container.decodeIfPresent(FunctionVersionBinding.self, forKey: .functionBinding)
        self.publishedVersion = try container.decodeIfPresent(FunctionVersionBinding.self, forKey: .publishedVersion)
        self.upgradeAvailable = try container.decode(Bool.self, forKey: .upgradeAvailable)
        self.parameterChanges = try container.decodeIfPresent(FunctionParameterChanges.self, forKey: .parameterChanges)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.functionBinding, forKey: .functionBinding)
        try container.encodeIfPresent(self.publishedVersion, forKey: .publishedVersion)
        try container.encode(self.upgradeAvailable, forKey: .upgradeAvailable)
        try container.encodeIfPresent(self.parameterChanges, forKey: .parameterChanges)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case functionBinding
        case publishedVersion
        case upgradeAvailable
        case parameterChanges
    }
}