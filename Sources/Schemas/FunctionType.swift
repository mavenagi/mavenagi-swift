import Foundation

/// What a function is written to run as. It fixes what the function receives as input, so it is
/// set when the function is created and never changes.
public enum FunctionType: String, Codable, Hashable, CaseIterable, Sendable {
    /// Runs an Action. Receives the Action's declared parameters, validated.
    case action = "ACTION"
    /// Runs an event Trigger. Receives the event payload.
    case trigger = "TRIGGER"
    /// Runs a Conversation Kickoff. Receives no parameters.
    case conversationKickoff = "CONVERSATION_KICKOFF"
    /// Fetches the lookup data a knowledge base's fetch and convert Functions need, once per sync. See [Syncing a knowledge base](/docs/api-reference/api-reference/apps/functions#syncing-a-knowledge-base).
    case knowledgeFetchMetadata = "KNOWLEDGE_FETCH_METADATA"
    /// Fetches one page of raw records from a knowledge base's source. See [Syncing a knowledge base](/docs/api-reference/api-reference/apps/functions#syncing-a-knowledge-base).
    case knowledgeFetchDocuments = "KNOWLEDGE_FETCH_DOCUMENTS"
    /// Converts one page of raw records into knowledge documents. See [Syncing a knowledge base](/docs/api-reference/api-reference/apps/functions#syncing-a-knowledge-base).
    case knowledgeConvertDocuments = "KNOWLEDGE_CONVERT_DOCUMENTS"
}