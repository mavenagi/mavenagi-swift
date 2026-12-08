import Foundation

public struct FunctionRequest: Codable, Hashable, Sendable {
    /// ID that uniquely identifies this function. `appId` names the app that owns the function;
    /// the `X-Organization-Id` organization must be the app's owning organization. `type` must
    /// be `FUNCTION`.
    public let functionId: EntityIdWithoutAgent
    /// What the function is written to run as. It cannot change, so a request naming a different
    /// type for an existing function is rejected.
    public let functionType: FunctionType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        functionId: EntityIdWithoutAgent,
        functionType: FunctionType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.functionId = functionId
        self.functionType = functionType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.functionId = try container.decode(EntityIdWithoutAgent.self, forKey: .functionId)
        self.functionType = try container.decode(FunctionType.self, forKey: .functionType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.functionId, forKey: .functionId)
        try container.encode(self.functionType, forKey: .functionType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case functionId
        case functionType
    }
}