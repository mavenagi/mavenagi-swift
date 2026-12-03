import Foundation

public final class AgentsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Search for agents across all organizations.
    /// 
    /// Only Maven staff hold this permission.
    /// 
    /// <Note>**Required permission:** `read:all-organizations`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func search(request: AgentsSearchRequest, requestOptions: RequestOptions? = nil) async throws -> AgentsSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/agents",
            body: request,
            requestOptions: requestOptions,
            responseType: AgentsSearchResponse.self
        )
    }

    /// Lists all agents for an organization
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter organizationReferenceId: The ID of the organization.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(organizationReferenceId: String, requestOptions: RequestOptions? = nil) async throws -> [Agent] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/organizations/\(organizationReferenceId)/agents",
            requestOptions: requestOptions,
            responseType: [Agent].self
        )
    }

    /// Create a new agent
    /// 
    /// <Note>**Required permission:** `create:agents`</Note>
    ///
    /// - Parameter organizationReferenceId: The ID of the organization.
    /// - Parameter agentReferenceId: The ID of the agent.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(organizationReferenceId: String, agentReferenceId: String, request: CreateAgentRequest, requestOptions: RequestOptions? = nil) async throws -> Agent {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/organizations/\(organizationReferenceId)/agents/\(agentReferenceId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Agent.self
        )
    }

    /// Get an agent
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter organizationReferenceId: The ID of the organization.
    /// - Parameter agentReferenceId: The ID of the agent.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(organizationReferenceId: String, agentReferenceId: String, requestOptions: RequestOptions? = nil) async throws -> Agent {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/organizations/\(organizationReferenceId)/agents/\(agentReferenceId)",
            requestOptions: requestOptions,
            responseType: Agent.self
        )
    }

    /// Update mutable agent fields 
    /// All fields will overwrite the existing value on the agent only if provided.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter organizationReferenceId: The ID of the organization.
    /// - Parameter agentReferenceId: The ID of the agent.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patch(organizationReferenceId: String, agentReferenceId: String, request: Requests.AgentPatchRequest, requestOptions: RequestOptions? = nil) async throws -> Agent {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/organizations/\(organizationReferenceId)/agents/\(agentReferenceId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Agent.self
        )
    }

    /// Delete an agent.
    /// 
    /// <Note>**Required permission:** `delete:agents`</Note>
    ///
    /// - Parameter organizationReferenceId: The ID of the organization.
    /// - Parameter agentReferenceId: The ID of the agent.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(organizationReferenceId: String, agentReferenceId: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/organizations/\(organizationReferenceId)/agents/\(agentReferenceId)",
            requestOptions: requestOptions
        )
    }

    /// Get the agent's system fallback message and content-safety reply instructions.
    /// 
    /// Maven can turn on versioning for either setting. A versioned setting is listed in the
    /// agent's `migrations.versionedEntityTypes`, and its changes go through agent variants
    /// instead of applying to the agent directly.
    /// 
    /// - If either setting is versioned, name a variant. Each versioned setting comes back as
    ///   that variant has it: its staged edit if there is one, otherwise what was last
    ///   published; a setting that isn't versioned comes back as the agent has it. Without a
    ///   variant, the request is rejected with reason `VARIANT_REQUIRED`.
    /// - If neither setting is versioned, don't name a variant. Both come back as the agent has
    ///   them. Naming a variant is a 400.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter organizationReferenceId: The ID of the organization.
    /// - Parameter agentReferenceId: The ID of the agent.
    /// - Parameter variantReferenceId: The agent variant to read the settings through, by reference ID.
    /// - Parameter variantAppId: The App ID of the agent variant reference. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getVersionedSettings(organizationReferenceId: String, agentReferenceId: String, variantReferenceId: String? = nil, variantAppId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> VersionedAgentSettings {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/organizations/\(organizationReferenceId)/agents/\(agentReferenceId)/versioned-settings",
            queryParams: [
                "variantReferenceId": variantReferenceId.map { .string($0) }, 
                "variantAppId": variantAppId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: VersionedAgentSettings.self
        )
    }

    /// Update the agent's system fallback message and content-safety reply instructions. Only the
    /// fields you send change; send null to clear one.
    /// 
    /// - A versioned setting (listed in `migrations.versionedEntityTypes`) is staged in the
    ///   variant you name, and goes live when that variant is published.
    /// - A setting that isn't versioned is updated on the agent right away.
    /// 
    /// Name a variant if any setting you send is versioned (or, when you send none, if either
    /// is versioned), and don't name one otherwise, as for `getVersionedSettings`.
    /// 
    /// Returns what `getVersionedSettings` returns for the same variant. Without a variant,
    /// versioned settings are left out of the response.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter organizationReferenceId: The ID of the organization.
    /// - Parameter agentReferenceId: The ID of the agent.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patchVersionedSettings(organizationReferenceId: String, agentReferenceId: String, request: Requests.VersionedAgentSettingsPatchRequest, requestOptions: RequestOptions? = nil) async throws -> VersionedAgentSettings {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/organizations/\(organizationReferenceId)/agents/\(agentReferenceId)/versioned-settings",
            body: request,
            requestOptions: requestOptions,
            responseType: VersionedAgentSettings.self
        )
    }
}