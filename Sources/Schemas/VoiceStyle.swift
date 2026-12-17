import Foundation

/// A voice an agent can speak with. Each style is a Maven voice, not the voice of one voice model: Maven plays it with the closest voice of the model that runs the call. Maven can add styles.
public enum VoiceStyle: String, Codable, Hashable, CaseIterable, Sendable {
    /// An upbeat, energetic voice.
    case bright = "BRIGHT"
    /// A warm, welcoming voice.
    case warm = "WARM"
    /// A soft, calm voice.
    case calm = "CALM"
    /// A clear, professional voice.
    case clear = "CLEAR"
    /// A friendly, approachable voice.
    case friendly = "FRIENDLY"
    /// An even, measured voice.
    case steady = "STEADY"
    /// A low, resonant voice.
    case deep = "DEEP"
    /// A relaxed, easygoing voice.
    case casual = "CASUAL"
}