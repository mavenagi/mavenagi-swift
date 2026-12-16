import Foundation

/// How a simulation's mocks handled an action: whether an `actionMocks` entry named it, and whether its app was called.
public enum MockOutcome: String, Codable, Hashable, CaseIterable, Sendable {
    /// An `actionMocks` entry named the action and returned its `fixedResponse`. The app was not called.
    case mocked = "MOCKED"
    /// An `actionMocks` entry named the action with `callApp`, so its app was called.
    case passedThrough = "PASSED_THROUGH"
    /// No `actionMocks` entry named the action, and `defaultActionBehavior` returned its `fixedResponse`. The app was not called.
    case intercepted = "INTERCEPTED"
    /// No `actionMocks` entry named the action, and its app was called, by a `callApp` `defaultActionBehavior` or because none was set.
    case fellThrough = "FELL_THROUGH"
}