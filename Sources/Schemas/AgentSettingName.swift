import Foundation

/// An agent setting whose changes can go through agent variants, once Maven turns versioning on for it on the agent.
public enum AgentSettingName: String, Codable, Hashable, CaseIterable, Sendable {
    case systemFallbackMessage = "SYSTEM_FALLBACK_MESSAGE"
    case contentSafetyViolationResponsePromptText = "CONTENT_SAFETY_VIOLATION_RESPONSE_PROMPT_TEXT"
}