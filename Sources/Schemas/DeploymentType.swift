import Foundation

public enum DeploymentType: String, Codable, Hashable, CaseIterable, Sendable {
    /// GitHub + Vercel deployment. Code editor, deployments, and environment variables are all available.
    case vercelAndGithub = "VERCEL_AND_GITHUB"
    /// Vercel-only deployment (no GitHub). Code editor is hidden; deployments and environment variables are available.
    case vercelOnly = "VERCEL_ONLY"
    /// No deployment infrastructure. Only app credentials and capabilities are managed.
    case none = "NONE"
}