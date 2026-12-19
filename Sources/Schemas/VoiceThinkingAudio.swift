import Foundation

/// What a caller hears while an agent looks something up during a voice call. Maven can add sounds.
/// 
/// In development: only some voice calls play it, and Maven can turn it off for every agent.
public enum VoiceThinkingAudio: String, Codable, Hashable, CaseIterable, Sendable {
    /// Silence while the agent looks something up.
    case off = "OFF"
    /// Short bursts of keyboard typing, with pauses between them, while the agent looks something up.
    case typing = "TYPING"
}