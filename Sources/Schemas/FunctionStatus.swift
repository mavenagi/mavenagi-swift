import Foundation

/// Whether a function is open to new versions, and whether it still exists.
public enum FunctionStatus: String, Codable, Hashable, CaseIterable, Sendable {
    /// Versions can be created and published. This is the state a new function is created in.
    case active = "ACTIVE"
    /// The function is archived. It can still be read, and capabilities pinned to its versions
    /// keep running them, but no version can be created or published until it is ACTIVE again.
    case inactive = "INACTIVE"
    /// The function has been deleted. Set by the delete endpoint rather than by a patch, and
    /// never returned: a deleted function is a 404.
    case deleted = "DELETED"
}