import Foundation

/// How an agent sounds on voice calls. Each setting works the same on every voice model Maven uses, so the agent sounds the same if Maven moves its calls to a different model.
/// 
/// In development: calls connected with `connectVoice` use `style` and `speed`. Other voice calls
/// keep the voice that their voice app sets.
public struct VoiceSettings: Codable, Hashable, Sendable {
    /// The voice the agent speaks with. `WARM` by default.
    public let style: VoiceStyle
    /// How fast the agent speaks. `NORMAL` by default.
    public let speed: VoiceSpeed
    /// Whether Maven may record the agent's voice calls. `ON` by default.
    /// 
    /// With `ON`, Maven may record the agent's calls. With `OFF`, Maven may not record them.
    /// 
    /// In development: Maven doesn't apply this setting yet, and no call can opt out of recording.
    public let recording: VoiceCallRecording
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        style: VoiceStyle,
        speed: VoiceSpeed,
        recording: VoiceCallRecording,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.style = style
        self.speed = speed
        self.recording = recording
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.style = try container.decode(VoiceStyle.self, forKey: .style)
        self.speed = try container.decode(VoiceSpeed.self, forKey: .speed)
        self.recording = try container.decode(VoiceCallRecording.self, forKey: .recording)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.style, forKey: .style)
        try container.encode(self.speed, forKey: .speed)
        try container.encode(self.recording, forKey: .recording)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case style
        case speed
        case recording
    }
}