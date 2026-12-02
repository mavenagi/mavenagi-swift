import Foundation

/// A charter that differs between two variants, as each side has it: `before` is the version `fromVariantId` pins (for `diffWorkingSet`, the snapshot) and `after` the version `toVariantId` pins (the staged edit). Each side's `variantId` names the variant it comes from.
/// 
/// Each side carries its charter's rule in `precondition`, as `charters.get` does: absent only for a wildcard charter that applies to every conversation.
/// 
/// Switch on `type`, and treat a type you don't recognize as a change you can't describe, not as no change.
public enum CharterDiff: Codable, Hashable, Sendable {
    /// Only the `after` side has the charter; the `before` side lacks it or has it deleted.
    case added(Added)
    /// Only the `before` side has the charter; the `after` side lacks it or has it deleted.
    case deleted(Deleted)
    /// Both sides have the charter, at different versions.
    case modified(Modified)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .type)
        switch discriminant {
        case "added":
            self = .added(try Added(from: decoder))
        case "deleted":
            self = .deleted(try Deleted(from: decoder))
        case "modified":
            self = .modified(try Modified(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        switch self {
        case .added(let data):
            try data.encode(to: encoder)
        case .deleted(let data):
            try data.encode(to: encoder)
        case .modified(let data):
            try data.encode(to: encoder)
        }
    }

    /// Only the `after` side has the charter; the `before` side lacks it or has it deleted.
    public struct Added: Codable, Hashable, Sendable {
        public let type: String = "added"
        /// The charter as the `after` side has it.
        public let after: CharterResponse
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            after: CharterResponse,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.after = after
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.after = try container.decode(CharterResponse.self, forKey: .after)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.after, forKey: .after)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case after
        }
    }

    /// Only the `before` side has the charter; the `after` side lacks it or has it deleted.
    public struct Deleted: Codable, Hashable, Sendable {
        public let type: String = "deleted"
        /// The charter as the `before` side has it.
        public let before: CharterResponse
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            before: CharterResponse,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.before = before
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.before = try container.decode(CharterResponse.self, forKey: .before)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.before, forKey: .before)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case before
        }
    }

    /// Both sides have the charter, at different versions.
    public struct Modified: Codable, Hashable, Sendable {
        public let type: String = "modified"
        /// The charter as the `before` side has it.
        public let before: CharterResponse
        /// The charter as the `after` side has it.
        public let after: CharterResponse
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            before: CharterResponse,
            after: CharterResponse,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.before = before
            self.after = after
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.before = try container.decode(CharterResponse.self, forKey: .before)
            self.after = try container.decode(CharterResponse.self, forKey: .after)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.before, forKey: .before)
            try container.encode(self.after, forKey: .after)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case before
            case after
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}