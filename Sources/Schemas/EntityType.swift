import Foundation

public enum EntityType: String, Codable, Hashable, CaseIterable, Sendable {
    case agent = "AGENT"
    case conversation = "CONVERSATION"
    case conversationMessage = "CONVERSATION_MESSAGE"
    case knowledgeBase = "KNOWLEDGE_BASE"
    case knowledgeBaseVersion = "KNOWLEDGE_BASE_VERSION"
    case knowledgeDocument = "KNOWLEDGE_DOCUMENT"
    case action = "ACTION"
    case user = "USER"
    case event = "EVENT"
    case eventTrigger = "EVENT_TRIGGER"
    /// Deprecated. Use `USER` instead.
    case userProfile = "USER_PROFILE"
    /// A user merged across apps. `referenceId` is the agent user id (`AgentUser.id`).
    case agentUser = "AGENT_USER"
    case feedback = "FEEDBACK"
    case inboxItem = "INBOX_ITEM"
    case inboxItemFix = "INBOX_ITEM_FIX"
    case segment = "SEGMENT"
    case customer = "CUSTOMER"
    case intelligentField = "INTELLIGENT_FIELD"
    case charter = "CHARTER"
    case conversationKickoff = "CONVERSATION_KICKOFF"
    case agentVariant = "AGENT_VARIANT"
    case asset = "ASSET"
    case trafficConfig = "TRAFFIC_CONFIG"
    case scenario = "SCENARIO"
    case scenarioSuite = "SCENARIO_SUITE"
    case scenarioRun = "SCENARIO_RUN"
    /// The outcome of one scenario in one run. Minted by Maven, so `appId` is `maven`.
    case scenarioResult = "SCENARIO_RESULT"
    case function = "FUNCTION"
    case functionVersion = "FUNCTION_VERSION"
    /// In development. A person or a service account, identified above the organization level. No
    /// `EntityId` has this type: a mavenUser belongs to no organization or agent.
    case mavenUser = "MAVEN_USER"
}