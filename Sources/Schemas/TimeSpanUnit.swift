import Foundation

public enum TimeSpanUnit: String, Codable, Hashable, CaseIterable, Sendable {
    case minutes = "MINUTES"
    case hours = "HOURS"
    case days = "DAYS"
    case weeks = "WEEKS"
}