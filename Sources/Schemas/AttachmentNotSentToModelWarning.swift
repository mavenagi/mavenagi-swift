import Foundation

public struct AttachmentNotSentToModelWarning: Codable, Hashable, Sendable {
    public let reason: AttachmentNotSentToModelReason
    /// The mime-type of the attachment.
    public let attachmentType: String
    /// The name the attachment was uploaded with, if any.
    public let attachmentName: String?
    /// The size of the attachment in bytes, when known.
    public let sizeBytes: Int64?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        reason: AttachmentNotSentToModelReason,
        attachmentType: String,
        attachmentName: String? = nil,
        sizeBytes: Int64? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.reason = reason
        self.attachmentType = attachmentType
        self.attachmentName = attachmentName
        self.sizeBytes = sizeBytes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.reason = try container.decode(AttachmentNotSentToModelReason.self, forKey: .reason)
        self.attachmentType = try container.decode(String.self, forKey: .attachmentType)
        self.attachmentName = try container.decodeIfPresent(String.self, forKey: .attachmentName)
        self.sizeBytes = try container.decodeIfPresent(Int64.self, forKey: .sizeBytes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.reason, forKey: .reason)
        try container.encode(self.attachmentType, forKey: .attachmentType)
        try container.encodeIfPresent(self.attachmentName, forKey: .attachmentName)
        try container.encodeIfPresent(self.sizeBytes, forKey: .sizeBytes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case reason
        case attachmentType
        case attachmentName
        case sizeBytes
    }
}