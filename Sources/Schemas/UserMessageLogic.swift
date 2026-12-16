import Foundation

/// What Maven did to a user message when it received it.
public struct UserMessageLogic: Codable, Hashable, Sendable {
    /// The parts of the message's `text` that PII redaction masked, in text order, each with the
    /// PII category that matched it. The masked value itself is not kept. To stop a category
    /// from masking values, remove it from the agent's `enabledPiiCategories`.
    /// 
    /// The offsets index the untranslated `text`. When the request sets `translationLanguage`,
    /// the categories still apply but the offsets do not match the translated `text`.
    /// 
    /// Absent when nothing was masked or Maven did not record the masked parts, which includes
    /// messages saved before Maven recorded redactions.
    public let piiRedactions: [PiiRedaction]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        piiRedactions: [PiiRedaction]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.piiRedactions = piiRedactions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.piiRedactions = try container.decodeIfPresent([PiiRedaction].self, forKey: .piiRedactions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.piiRedactions, forKey: .piiRedactions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case piiRedactions
    }
}