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
    /// Shown in Agent Designer as "Record calls".
    /// 
    /// In development: only calls that `connectVoice` starts apply this setting. Other calls ignore it.
    public let recording: VoiceCallRecording
    /// What the caller hears while the agent looks something up during a call. Absent means `OFF`.
    /// 
    /// In development: only some voice calls play it, and Maven can turn it off for every agent.
    public let thinkingAudio: VoiceThinkingAudio?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        style: VoiceStyle,
        speed: VoiceSpeed,
        recording: VoiceCallRecording,
        thinkingAudio: VoiceThinkingAudio? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.style = style
        self.speed = speed
        self.recording = recording
        self.thinkingAudio = thinkingAudio
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.style = try container.decode(VoiceStyle.self, forKey: .style)
        self.speed = try container.decode(VoiceSpeed.self, forKey: .speed)
        self.recording = try container.decode(VoiceCallRecording.self, forKey: .recording)
        self.thinkingAudio = try container.decodeIfPresent(VoiceThinkingAudio.self, forKey: .thinkingAudio)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.style, forKey: .style)
        try container.encode(self.speed, forKey: .speed)
        try container.encode(self.recording, forKey: .recording)
        try container.encodeIfPresent(self.thinkingAudio, forKey: .thinkingAudio)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case style
        case speed
        case recording
        case thinkingAudio
    }
}