import Foundation

public final class OrganizationsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Search for organizations across Maven, sorted by organization ID, ascending unless
    /// `sortDesc` is true. An organization is returned whether or not it has agents.
    /// A page holds at most 1000 organizations.
    /// 
    /// Only Maven staff hold this permission.
    /// 
    /// <Note>**Required permission:** `read:all-organizations`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func search(request: OrganizationsSearchRequest, requestOptions: RequestOptions? = nil) async throws -> OrganizationsSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/organizations",
            body: request,
            requestOptions: requestOptions,
            responseType: OrganizationsSearchResponse.self
        )
    }

    /// Create a new organization.
    /// 
    /// Only Maven staff hold this permission.
    /// 
    /// <Note>**Required permission:** `create:organization`</Note>
    ///
    /// - Parameter organizationReferenceId: The reference ID of the organization.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(organizationReferenceId: String, request: CreateOrganizationRequest, requestOptions: RequestOptions? = nil) async throws -> Organization {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/organizations/\(organizationReferenceId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Organization.self
        )
    }

    /// Get an organization by ID
    /// 
    /// <Note>**Required permission:** `read:organization`</Note>
    ///
    /// - Parameter organizationReferenceId: The reference ID of the organization.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(organizationReferenceId: String, requestOptions: RequestOptions? = nil) async throws -> Organization {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/organizations/\(organizationReferenceId)",
            requestOptions: requestOptions,
            responseType: Organization.self
        )
    }

    /// Update mutable organization fields.
    /// All fields will overwrite the existing value on the organization only if provided.
    /// 
    /// <Note>**Required permission:** `edit:organization`</Note>
    ///
    /// - Parameter organizationReferenceId: The reference ID of the organization.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patch(organizationReferenceId: String, request: OrganizationPatchRequest, requestOptions: RequestOptions? = nil) async throws -> Organization {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/organizations/\(organizationReferenceId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Organization.self
        )
    }

    /// Delete an organization.
    /// 
    /// <Note>**Required permission:** `delete:organization`</Note>
    ///
    /// - Parameter organizationReferenceId: The reference ID of the organization.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(organizationReferenceId: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/organizations/\(organizationReferenceId)",
            requestOptions: requestOptions
        )
    }

    /// Retrieves structured conversation data across all organizations, formatted as a table, 
    /// allowing users to group, filter, and define specific metrics to display as columns.
    /// 
    /// Only Maven staff hold this permission.
    /// 
    /// <Note>**Required permission:** `read:all-organizations`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getConversationTable(request: ConversationTableRequest, requestOptions: RequestOptions? = nil) async throws -> ConversationTableResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/organizations/tables/conversations",
            body: request,
            requestOptions: requestOptions,
            responseType: ConversationTableResponse.self
        )
    }

    /// Fetches conversation data across all organizations, visualized in a chart format. 
    /// Supported chart types include pie chart, date histogram, and stacked bar charts.
    /// 
    /// Only Maven staff hold this permission.
    /// 
    /// <Note>**Required permission:** `read:all-organizations`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getConversationChart(request: ConversationChartRequest, requestOptions: RequestOptions? = nil) async throws -> ChartResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/organizations/charts/conversations",
            body: request,
            requestOptions: requestOptions,
            responseType: ChartResponse.self
        )
    }
}