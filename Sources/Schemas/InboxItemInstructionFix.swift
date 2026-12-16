import Foundation

/// One way to fix the problem that a custom inbox item describes, written as instructions for an LLM.
/// 
/// Maven does not make the change. To use a fix, follow its `instructions` with the tools that they name, and confirm with the person that the change is done. Then call `inbox.patch` with the item's `id.referenceId` as `inboxItemId`, its `id.appId` as `appId`, and `status` set to `USER_RESOLVED`.
public struct InboxItemInstructionFix: Codable, Hashable, Sendable {
    /// A short label that the person picks the fix by, such as "Clear the prompt text".
    public let name: String
    /// What an LLM does to make the fix, such as which tool to call and what to confirm with the person first.
    public let instructions: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String,
        instructions: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.instructions = instructions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.instructions = try container.decode(String.self, forKey: .instructions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.instructions, forKey: .instructions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case instructions
    }
}