import Foundation

/// Whether a scenario or scenario suite is in use, and whether it still exists.
public enum ScenarioStatus: String, Codable, Hashable, CaseIterable, Sendable {
    /// In use. A run started from a suite includes the suite's active scenarios.
    case active = "ACTIVE"
    /// Exists but is not in use. This is the status a new scenario gets. A run of a
    /// whole suite skips inactive scenarios; naming one in a target's `scenarioIds` still
    /// runs it.
    case inactive = "INACTIVE"
    /// Soft deleted, and cannot be modified. Set by the delete endpoint rather than by a
    /// create or patch; creating the same reference ID again creates a new one.
    case deleted = "DELETED"
}