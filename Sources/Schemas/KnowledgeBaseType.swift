import Foundation

/// API knowledge bases are managed by a Maven App.
/// All other knowledge base types are deprecated and can not be created.
/// `createOrUpdateKnowledgeBase` always creates an `API` knowledge base, and its request
/// takes no type.
public enum KnowledgeBaseType: String, Codable, Hashable, CaseIterable, Sendable {
    /// Shown in Agent Designer as "Maven app".
    case api = "API"
    case url = "URL"
    case manual = "MANUAL"
    /// No longer returned. RSS knowledge bases are `LEGACY`; filtering on `RSS` still matches them.
    case rss = "RSS"
    case legacy = "LEGACY"
}