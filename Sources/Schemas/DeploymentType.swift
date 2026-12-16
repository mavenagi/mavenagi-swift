import Foundation

/// How Maven hosts an app's code.
public enum DeploymentType: String, Codable, Hashable, CaseIterable, Sendable {
    /// A hosted deployment made in App Studio, deployed from a GitHub repository.
    case vercelAndGithub = "VERCEL_AND_GITHUB"
    /// A hosted deployment made in App Studio, with no GitHub repository.
    case vercelOnly = "VERCEL_ONLY"
    /// No hosted deployment. The app's code runs as Functions.
    case none = "NONE"
}