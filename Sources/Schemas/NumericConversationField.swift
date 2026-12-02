import Foundation

public enum NumericConversationField: String, Codable, Hashable, CaseIterable, Sendable {
    case thumbsUpCount = "ThumbsUpCount"
    case thumbsDownCount = "ThumbsDownCount"
    case insertCount = "InsertCount"
    case userMessageCount = "UserMessageCount"
    case botMessageCount = "BotMessageCount"
    case handleTime = "HandleTime"
    case firstResponseTime = "FirstResponseTime"
    case predictedNps = "PredictedNPS"
    case csat = "Csat"
    case actionExecutionCount = "ActionExecutionCount"
    case actionErrorCount = "ActionErrorCount"
    /// How long each action call took, in milliseconds. Measured per action call rather than per
    /// conversation, so a conversation with twenty calls contributes twenty values. A call with
    /// no measured duration contributes none, rather than zero: one that timed out or threw
    /// before it ran, and every call recorded before per-action timing (September 2026).
    /// 
    /// Grouping by `Actions` with this metric gives one series per action, each holding only
    /// that action's calls; an action none of whose calls has a duration has no series, and the `actions` filter narrows the calls measured to those actions.
    /// That grouping has to be the last one (in a bar chart, the `barDefinition`, not the
    /// `verticalGrouping`), and every metric in the request has to be `ActionDuration`. Grouping by `ErroredActions` or `IncompleteActions` is rejected, since
    /// those group conversations, not calls. A group or interval with no measured call has no
    /// value for an average, minimum, maximum, median or percentile, rather than zero.
    case actionDuration = "ActionDuration"
    /// Selects a NUMBER-validated intelligent field rather than a built-in numeric field.
    /// When used, `intelligentFieldId` must also be set to identify which field.
    case intelligentField = "IntelligentField"
}