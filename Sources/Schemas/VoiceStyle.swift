import Foundation

/// A voice an agent can speak with. Each style is a Maven voice, not the voice of one voice model: Maven plays it with the closest voice of the model that runs the call. Maven can add styles.
public enum VoiceStyle: String, Codable, Hashable, CaseIterable, Sendable {
    /// An upbeat, energetic feminine voice.
    case bright = "BRIGHT"
    /// A warm, welcoming feminine voice.
    case warm = "WARM"
    /// A soft, calm feminine voice.
    case calm = "CALM"
    /// A clear, professional feminine voice.
    case clear = "CLEAR"
    /// A friendly, approachable masculine voice.
    case friendly = "FRIENDLY"
    /// An even, measured masculine voice.
    case steady = "STEADY"
    /// A low, resonant masculine voice.
    case deep = "DEEP"
    /// A relaxed, easygoing masculine voice.
    case casual = "CASUAL"
}