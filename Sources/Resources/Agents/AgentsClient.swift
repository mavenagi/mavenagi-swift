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

    /// Get the agent's settings that can be versioned per agent variant (see `AgentSettingName`).
    /// 
    /// Name a variant exactly when a setting is versioned on the agent (listed in its
    /// `migrations.versionedEntityTypes`); otherwise it is a 400, with reason `VARIANT_REQUIRED` when no
    /// variant is named. Each versioned setting is returned as the variant sees it, its staged
    /// edit over its published snapshot; the rest as the agent holds them.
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

    /// Update the agent's settings that can be versioned per agent variant (see `AgentSettingName`).
    /// Only the specified fields change; a null value clears one.
    /// 
    /// A specified setting that is versioned on the agent is staged in the named variant, live once
    /// the variant is published; the rest are updated on the agent directly. The variant rule of
    /// `getVersionedSettings` applies to the specified settings (to all, when none is specified).
    /// The response is what `getVersionedSettings` returns for the same variant; with none named,
    /// versioned settings are omitted.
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