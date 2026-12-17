import Foundation

/// How a voice call carries its audio.
public enum VoiceProtocol: String, Codable, Hashable, CaseIterable, Sendable {
    /// WebRTC, signaled with WHIP. For browsers.
    case webrtc = "WEBRTC"
    /// Audio in JSON messages over a WebSocket. For servers and browsers.
    case websocket = "WEBSOCKET"
    /// A SIP call with RTP audio. For telephony.
    case sip = "SIP"
}