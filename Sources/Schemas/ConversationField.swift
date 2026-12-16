import Foundation

public enum ConversationField: String, Codable, Hashable, CaseIterable, Sendable {
    case category = "Category"
    case firstResponseTime = "FirstResponseTime"
    case handleTime = "HandleTime"
    /// Shown in Agent Designer Insights as the "Top agents" table.
    case humanAgents = "HumanAgents"
    case humanAgentsWithInserts = "HumanAgentsWithInserts"
    case app = "App"
    case sentiment = "Sentiment"
    case qualityReason = "QualityReason"
    case resolutionStatus = "ResolutionStatus"
    case resolvedByMaven = "ResolvedByMaven"
    case quality = "Quality"
    /// The users who sent messages in the conversation. Shown in Agent Designer as "Active users"
    /// when counted distinctly.
    /// 
    /// A distinct count counts each user once, whether or not they have an email or phone
    /// number, so anonymous users are counted too. It counts every user who sent a message or
    /// gave feedback, including human agents who send messages through the API. Grouping and
    /// filtering by `Users` match the users' emails and phone numbers instead, so a user with
    /// neither has no group.
    /// 
    /// Users are counted per agent, so a count across agents counts a person once for each
    /// agent they chatted with. A person who chats anonymously and later with an email or phone
    /// number counts as two users unless their profiles are merged. A conversation from an older
    /// chat surface that does not record its users is not counted.
    case users = "Users"
    case responseLength = "ResponseLength"
    case thumbsUpCount = "ThumbsUpCount"
    case thumbsDownCount = "ThumbsDownCount"
    case insertCount = "InsertCount"
    case tags = "Tags"
    /// Shown in Agent Designer as "Customer interactions".
    case userMessageCount = "UserMessageCount"
    case botMessageCount = "BotMessageCount"
    case languages = "Languages"
    case actions = "Actions"
    case incompleteActions = "IncompleteActions"
    case erroredActions = "ErroredActions"
    case actionExecutionCount = "ActionExecutionCount"
    case actionErrorCount = "ActionErrorCount"
    case charters = "Charters"
    /// Shown in Agent Designer Insights as the "Top knowledge documents" table.
    case sources = "Sources"
    case createdAt = "CreatedAt"
    case predictedNps = "PredictedNPS"
    case csat = "Csat"
    case organizationId = "OrganizationId"
    case agentId = "AgentId"
    /// The environment configured on the agent: DEMO, STAGING, or PRODUCTION. Constant within a
    /// single agent, so it only separates conversations on a cross-agent request.
    case agentEnvironment = "AgentEnvironment"
    case inboxItems = "InboxItems"
    case involvedApps = "InvolvedApps"
    /// In development, part of agent versioning. The agent variant the conversation is pinned
    /// to (its `variantId`). A conversation from before the agent's conversations were pinned
    /// has none; grouping puts those under `BEFORE_VERSIONING`. In a table row a variant is an
    /// `entityId` value and `BEFORE_VERSIONING` a `string` value.
    case variant = "Variant"
    /// Selects an intelligent field rather than a built-in conversation field.
    /// When used, `intelligentFieldId` must also be set to identify which field.
    /// Grouping by it splits that one field's conversations by value; to split conversations by
    /// which fields they have, use `IntelligentFields`.
    case intelligentField = "IntelligentField"
    /// Groups conversations by each intelligent field that has a value on them: one bucket per
    /// field, keyed by the field as an `entityId` value. A conversation with three fields counts
    /// once under each, as with `Actions`. A field counts when the conversation has a value for
    /// it, an undetermined one included: the same conversations an `intelligentFields`
    /// `EXISTS` condition matches. Only conversation-level fields are on a conversation.
    /// 
    /// Unlike `IntelligentField`, it takes no `intelligentFieldId` and doesn't look at values.
    /// Combine it with `Variant` to see which fields each variant's conversations have.
    /// 
    /// It only works as a grouping: a metric targeting it, such as a `distinctCount`, is
    /// rejected with a 400.
    case intelligentFields = "IntelligentFields"
}