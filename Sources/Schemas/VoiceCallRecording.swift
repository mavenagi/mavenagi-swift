import Foundation

/// Whether Maven may record an agent's voice calls.
/// 
/// In development: Maven doesn't apply this setting yet.
public enum VoiceCallRecording: String, Codable, Hashable, CaseIterable, Sendable {
    /// Maven may record the agent's calls.
    case on = "ON"
    /// Maven may not record the agent's calls.
    case off = "OFF"
}