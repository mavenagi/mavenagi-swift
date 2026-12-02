import Foundation

/// An agent setting that can be versioned per agent variant.
public enum AgentSettingName: String, Codable, Hashable, CaseIterable, Sendable {
    case systemFallbackMessage = "SYSTEM_FALLBACK_MESSAGE"
    case contentSafetyViolationResponsePromptText = "CONTENT_SAFETY_VIOLATION_RESPONSE_PROMPT_TEXT"
}