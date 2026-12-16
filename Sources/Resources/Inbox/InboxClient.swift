import Foundation

public final class InboxClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Retrieve a paginated list of inbox items for an agent.
    /// 
    /// Pagination is limited to the first 10,000 matching inbox items: `(page + 1) * size` must not
    /// exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to reach
    /// later results.
    /// 
    /// <Note>**Required permission:** `read:agents`. A search whose results include a Duplicate Documents item also needs `read:documents`.</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func search(request: InboxSearchRequest, requestOptions: RequestOptions? = nil) async throws -> InboxSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/inbox/search",
            body: request,
            requestOptions: requestOptions,
            responseType: InboxSearchResponse.self
        )
    }

    /// Update an inbox item or create it if it doesn't exist.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createOrUpdate(request: InboxItemCreateRequest, requestOptions: RequestOptions? = nil) async throws -> InboxItem {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/inbox",
            body: request,
            requestOptions: requestOptions,
            responseType: InboxItem.self
        )
    }

    /// Update mutable inbox item fields. Only supported for custom inbox items.
    /// 
    /// The `appId` field can be provided to update a inbox item owned by a different app.
    /// All other fields will overwrite the existing value on the inbox item only if provided.
    /// 
    /// When the person finishes one of a custom item's `fixes`, set `status` to `USER_RESOLVED`.
    /// 
    /// <Note>**Required permission:** `edit:agents`. Patching a Duplicate Documents item also needs `read:documents`.</Note>
    ///
    /// - Parameter inboxItemId: The ID of the inbox item to patch
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patch(inboxItemId: String, request: Requests.InboxItemPatchRequest, requestOptions: RequestOptions? = nil) async throws -> InboxItem {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/inbox/\(inboxItemId)",
            body: request,
            requestOptions: requestOptions,
            responseType: InboxItem.self
        )
    }

    /// Update inbox item tag fields. All tags provided will overwrite the existing tags on the inbox item.
    /// 
    /// <Note>**Required permission:** `edit:agents`. Updating tags on a Missing Knowledge or Duplicate Documents item also needs `read:agents`, and on a Duplicate Documents item `read:documents` too.</Note>
    ///
    /// - Parameter inboxItemId: The ID of the inbox item to add tags to.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func applyTags(inboxItemId: String, request: Requests.InboxItemApplyTagsRequest, requestOptions: RequestOptions? = nil) async throws -> InboxItem {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/inbox/\(inboxItemId)/tags",
            body: request,
            requestOptions: requestOptions,
            responseType: InboxItem.self
        )
    }

    /// Retrieve details of a specific inbox item by its ID.
    /// 
    /// <Note>**Required permission:** `read:agents`. Getting a Duplicate Documents item also needs `read:documents`.</Note>
    ///
    /// - Parameter inboxItemId: The ID of the inbox item to get. All other entity ID fields are inferred from the request.
    /// - Parameter appId: The App ID of the inbox item to retrieve
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(inboxItemId: String, appId: String, requestOptions: RequestOptions? = nil) async throws -> InboxItem {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/inbox/\(inboxItemId)",
            queryParams: [
                "appId": .string(appId)
            ],
            requestOptions: requestOptions,
            responseType: InboxItem.self
        )
    }

    /// Retrieve a suggested fix. Includes document information if the fix is a Missing Knowledge suggestion.
    /// 
    /// <Note>**Required permission:** `read:agents`. Getting a Duplicate Documents fix also needs `read:documents`.</Note>
    ///
    /// - Parameter inboxItemFixId: Unique identifier for the inbox fix.
    /// - Parameter appId: The App ID of the inbox item fix to retrieve
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getFix(inboxItemFixId: String, appId: String, requestOptions: RequestOptions? = nil) async throws -> InboxItemFix {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/inbox/fix/\(inboxItemFixId)",
            queryParams: [
                "appId": .string(appId)
            ],
            requestOptions: requestOptions,
            responseType: InboxItemFix.self
        )
    }

    /// Apply a list of fixes belonging to an inbox item.
    /// 
    /// <Note>**Required permission:** `edit:agents`. Applying fixes also needs `read:agents`. A Missing Knowledge fix also needs `create:documents`, and a Duplicate Documents fix also needs `read:documents`, `edit:documents` and `create:documents`.</Note>
    ///
    /// - Parameter inboxItemId: Unique identifier for the inbox item.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func applyFixes(inboxItemId: String, request: ApplyFixesRequest, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/inbox/\(inboxItemId)/applyfixes",
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Ignore a specific inbox item by its ID.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter inboxItemId: Unique identifier for the inbox item.
    /// - Parameter appId: The App ID of the inbox item fix to ignore
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func ignore(inboxItemId: String, appId: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/inbox/\(inboxItemId)/ignore",
            queryParams: [
                "appId": .string(appId)
            ],
            requestOptions: requestOptions
        )
    }
}