import Foundation

public enum ScheduleInterval: String, Codable, Hashable, CaseIterable, Sendable {
    /// Daily. Without `at`, about once every 24 hours.
    case day = "DAY"
    /// Weekly. Without `at`, about once every 7 days.
    case week = "WEEK"
}