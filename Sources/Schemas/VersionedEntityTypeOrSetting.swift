import Foundation

/// An entity type or an agent setting whose writes go through agent variants.
public enum VersionedEntityTypeOrSetting: Codable, Hashable, Sendable {
    case agentSettingName(AgentSettingName)
    case entityType(EntityType)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(AgentSettingName.self) {
            self = .agentSettingName(value)
        } else if let value = try? container.decode(EntityType.self) {
            self = .entityType(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .agentSettingName(let value):
            try container.encode(value)
        case .entityType(let value):
            try container.encode(value)
        }
    }
}