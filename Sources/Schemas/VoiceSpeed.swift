import Foundation

/// How fast an agent speaks on voice calls.
public enum VoiceSpeed: String, Codable, Hashable, CaseIterable, Sendable {
    /// Slower than the voice model's normal speed.
    case slower = "SLOWER"
    /// The voice model's normal speed. Shown in Agent Designer as "Natural".
    case normal = "NORMAL"
    /// Faster than the voice model's normal speed.
    case faster = "FASTER"
}