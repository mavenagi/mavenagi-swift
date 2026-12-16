import Foundation

public final class FunctionsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Create or update a function in the app named by `functionId.appId`. The `X-Organization-Id`
    /// organization must be the app's owning organization. A new function has no versions until one
    /// is created.
    /// 
    /// So the app can't be one you only installed, or one that calls on your behalf, such as the
    /// Maven MCP server's own app `mcp`: naming one returns 404. Put an agent's functions in its
    /// own app, which `apps.search` lists and whose ID usually ends in `-default`.
    /// 
    /// The call is idempotent: a function with this ID is returned unchanged, and a request naming a
    /// different `functionType` than the function's is a 409. When no function has this ID,
    /// including when one with this ID was deleted, a new function is created with no versions and
    /// no published version. Reusing a deleted function's ID keeps its `functionType`: a request
    /// naming another type is a 409.
    /// 
    /// <Note>**Required permission:** `edit:apps`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createOrUpdate(request: FunctionRequest, requestOptions: RequestOptions? = nil) async throws -> FunctionResponse {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/functions",
            body: request,
            requestOptions: requestOptions,
            responseType: FunctionResponse.self
        )
    }

    /// Get a function by its reference ID. A deleted function returns 404. Only the app's owning
    /// organization, named by `X-Organization-Id`, can read it; any other organization gets 404,
    /// including one that has the app installed.
    /// 
    /// <Note>**Required permission:** `read:apps`</Note>
    ///
    /// - Parameter functionReferenceId: The reference ID of the function to get.
    /// - Parameter appId: The App ID of the function to get. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(functionReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> FunctionResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/functions/\(functionReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: FunctionResponse.self
        )
    }

    /// Set a function's status to ACTIVE or INACTIVE. An INACTIVE function can still be read, and
    /// capabilities pinned to its versions keep running them, but no version can be created or
    /// published for it until it is ACTIVE again. DELETED is rejected; use `delete` instead.
    /// 
    /// A function that a capability still uses can't be made INACTIVE, and the request is rejected
    /// with 409. The `X-Organization-Id` organization must be the app's owning organization.
    /// 
    /// <Note>**Required permission:** `edit:apps`</Note>
    ///
    /// - Parameter functionReferenceId: The reference ID of the function to update.
    /// - Parameter appId: The App ID of the function to update. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patch(functionReferenceId: String, appId: String? = nil, request: Requests.FunctionPatchRequest, requestOptions: RequestOptions? = nil) async throws -> FunctionResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/functions/\(functionReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: FunctionResponse.self
        )
    }

    /// Delete a function and return it as it was before the delete. Afterwards `get` returns 404
    /// for its ID, search leaves it out, and deleting it again returns 404. `createOrUpdate` with
    /// its ID creates a new function that shares none of its versions. Capabilities pinned to its
    /// versions keep running them. A function that a capability still uses can't be deleted, and
    /// the request is rejected with 409. The `X-Organization-Id` organization must be the app's
    /// owning organization.
    /// 
    /// <Note>**Required permission:** `edit:apps`</Note>
    ///
    /// - Parameter functionReferenceId: The reference ID of the function to delete.
    /// - Parameter appId: The App ID of the function to delete. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(functionReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> FunctionResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/functions/\(functionReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: FunctionResponse.self
        )
    }

    /// Search the functions belonging to an app, newest first by default. Only ACTIVE functions
    /// are returned unless `statuses` says otherwise, and deleted functions are never returned.
    /// Only the app's owning organization, named by `X-Organization-Id`, can search them; any
    /// other organization gets 404.
    /// 
    /// <Note>**Required permission:** `read:apps`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func search(request: FunctionsSearchRequest, requestOptions: RequestOptions? = nil) async throws -> FunctionsSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/functions/search",
            body: request,
            requestOptions: requestOptions,
            responseType: FunctionsSearchResponse.self
        )
    }

    /// Deploy a new immutable version from the code and parameters given. A function's first version
    /// is published; later versions are drafts until `publish` selects one. A deleted function
    /// returns 404, and an INACTIVE one returns 400. The `X-Organization-Id` organization must be
    /// the app's owning organization.
    /// 
    /// <Note>**Required permission:** `edit:apps`</Note>
    ///
    /// - Parameter functionReferenceId: The reference ID of the function to add a version to.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createVersion(functionReferenceId: String, request: Requests.FunctionVersionRequest, requestOptions: RequestOptions? = nil) async throws -> FunctionVersionResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/functions/\(functionReferenceId)/versions",
            body: request,
            requestOptions: requestOptions,
            responseType: FunctionVersionResponse.self
        )
    }

    /// Get a version, including its code, drafts included. A deleted function's versions are not
    /// reachable here and return 404. Only the app's owning organization, named by
    /// `X-Organization-Id`, can read it; any other organization gets 404.
    /// 
    /// <Note>**Required permission:** `read:apps`</Note>
    ///
    /// - Parameter functionReferenceId: The reference ID of the function.
    /// - Parameter versionReferenceId: The reference ID of the version to get.
    /// - Parameter appId: The App ID of the function. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getVersion(functionReferenceId: String, versionReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> FunctionVersionResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/functions/\(functionReferenceId)/versions/\(versionReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: FunctionVersionResponse.self
        )
    }

    /// List a function's versions without their code, newest first by default, drafts included. A
    /// deleted function returns 404. Only the app's owning organization, named by
    /// `X-Organization-Id`, can list them; any other organization gets 404.
    /// 
    /// <Note>**Required permission:** `read:apps`</Note>
    ///
    /// - Parameter functionReferenceId: The reference ID of the function whose versions to list.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchVersions(functionReferenceId: String, request: FunctionVersionsSearchRequest, requestOptions: RequestOptions? = nil) async throws -> FunctionVersionsSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/functions/\(functionReferenceId)/versions/search",
            body: request,
            requestOptions: requestOptions,
            responseType: FunctionVersionsSearchResponse.self
        )
    }

    /// Release a version and make it the function's published version, which new
    /// installations use. Capabilities keep running the version they are pinned to. A deleted
    /// function returns 404, and an INACTIVE one returns 400. The `X-Organization-Id` organization
    /// must be the app's owning organization.
    /// 
    /// <Note>**Required permission:** `edit:apps`</Note>
    ///
    /// - Parameter functionReferenceId: The reference ID of the function to publish.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func publish(functionReferenceId: String, request: PublishFunctionRequest, requestOptions: RequestOptions? = nil) async throws -> FunctionResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/functions/\(functionReferenceId)/publish",
            body: request,
            requestOptions: requestOptions,
            responseType: FunctionResponse.self
        )
    }

    /// Invoke a version with caller-supplied parameters, so a draft can be exercised before it is
    /// published. Only the app's owning organization, named by `X-Organization-Id`, can execute it;
    /// any other organization gets 404, including one that has the app installed. The app must be
    /// installed on the `X-Agent-Id` agent, which is required, and the run uses that installation's
    /// settings; otherwise the request returns 404. A preinstalled app runs with empty settings on
    /// an agent where it has no installation. A deleted function returns 404, though capabilities
    /// pinned to its versions keep running them, and a version that is not deployed returns 400. A
    /// parameter the version does not declare, or a value whose JSON type differs from the declared
    /// one, returns 400 before the function runs. An error thrown by the function's own code is
    /// returned with status ERROR and its message in `errorMessage`.
    /// 
    /// <Note>**Required permission:** `edit:apps`</Note>
    ///
    /// - Parameter functionReferenceId: The reference ID of the function to execute.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func execute(functionReferenceId: String, request: ExecuteFunctionRequest, requestOptions: RequestOptions? = nil) async throws -> ExecuteFunctionResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/functions/\(functionReferenceId)/execute",
            body: request,
            requestOptions: requestOptions,
            responseType: ExecuteFunctionResponse.self
        )
    }
}