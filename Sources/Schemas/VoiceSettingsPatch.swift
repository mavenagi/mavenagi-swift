import Foundation

/// A change to an agent's `VoiceSettings`. An absent field is left as it is.
public struct VoiceSettingsPatch: Codable, Hashable, Sendable {
    /// The voice the agent speaks with. See `VoiceSettings.style`.
    public let style: VoiceStyle?
    /// How fast the agent speaks. See `VoiceSettings.speed`.
    public let speed: VoiceSpeed?
    /// Whether Maven may record the agent's voice calls. See `VoiceSettings.recording`.
    public let recording: VoiceCallRecording?
    /// What the caller hears while the agent looks something up. See `VoiceSettings.thinkingAudio`.
    public let thinkingAudio: VoiceThinkingAudio?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        style: VoiceStyle? = nil,
        speed: VoiceSpeed? = nil,
        recording: VoiceCallRecording? = nil,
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
        self.style = try container.decodeIfPresent(VoiceStyle.self, forKey: .style)
        self.speed = try container.decodeIfPresent(VoiceSpeed.self, forKey: .speed)
        self.recording = try container.decodeIfPresent(VoiceCallRecording.self, forKey: .recording)
        self.thinkingAudio = try container.decodeIfPresent(VoiceThinkingAudio.self, forKey: .thinkingAudio)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.style, forKey: .style)
        try container.encodeIfPresent(self.speed, forKey: .speed)
        try container.encodeIfPresent(self.recording, forKey: .recording)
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