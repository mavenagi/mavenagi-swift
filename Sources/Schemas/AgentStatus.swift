import Foundation

/// Where an agent is in its lifecycle. A deleted agent is never returned.
public enum AgentStatus: String, Codable, Hashable, CaseIterable, Sendable {
    /// The agent is in use.
    case active = "ACTIVE"
    /// The agent is archived: marked as no longer in use. Its scheduled triggers don't run. Otherwise it still works as an `ACTIVE` agent does, answering conversations and running its event triggers and apps, and it can be read and edited. Archived agents that stay unused may be deleted automatically in the future. Shown in Agent Designer as "Archived".
    case inactive = "INACTIVE"
}