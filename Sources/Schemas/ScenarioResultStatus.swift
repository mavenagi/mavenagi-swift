import Foundation

public enum ScenarioResultStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending = "PENDING"
    case running = "RUNNING"
    case passed = "PASSED"
    case failed = "FAILED"
    case error = "ERROR"
    case timedOut = "TIMED_OUT"
}