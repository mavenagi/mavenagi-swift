import Foundation

/// A key the caller pressed on their phone keypad. Send one message for each key, as the caller
/// presses it. The server does not detect keypad tones in `user_audio_chunk` audio, so a client
/// that receives keys out of band, for example from a phone system, must send them here.
/// `#` ends a keypad entry, such as an account number.
public struct ClientDtmf: Codable, Hashable, Sendable {
    public let type: Dtmf
    /// The key, one of `0`-`9`, `*`, `#` and `A`-`D`.
    public let digit: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: Dtmf,
        digit: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.digit = digit
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decode(Dtmf.self, forKey: .type)
        self.digit = try container.decode(String.self, forKey: .digit)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.digit, forKey: .digit)
    }

    public enum Dtmf: String, Codable, Hashable, CaseIterable, Sendable {
        case dtmf
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case digit
    }
}