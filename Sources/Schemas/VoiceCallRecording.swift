import Foundation

/// Whether Maven may record an agent's voice calls.
/// 
/// In development: only calls that `connectVoice` starts apply this setting. Other calls ignore it.
public enum VoiceCallRecording: String, Codable, Hashable, CaseIterable, Sendable {
    /// Maven may record the agent's calls.
    case on = "ON"
    /// Maven may not record the agent's calls.
    case off = "OFF"
}