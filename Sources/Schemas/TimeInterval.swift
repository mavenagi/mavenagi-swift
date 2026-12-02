import Foundation

/// Time interval for grouping data. Fine intervals cap how long a time range they can cover;
/// a longer range returns a 400 error.
/// - `HOUR`: needs a `createdAfter` date in the filter and covers at most 180 days.
/// - `DAY`: covers at most 1,830 days (about 5 years).
/// - `WEEK`: covers at most 3,660 days (about 10 years).
/// - `MONTH` and `YEAR`: no limit.
/// The range runs from the filter's `createdAfter` to its `createdBefore`, or to now when
/// `createdBefore` is omitted. `DAY` and `WEEK` are only checked when the filter sets
/// `createdAfter`.
public enum TimeInterval: String, Codable, Hashable, CaseIterable, Sendable {
    case hour = "HOUR"
    case day = "DAY"
    case week = "WEEK"
    case month = "MONTH"
    case year = "YEAR"
}