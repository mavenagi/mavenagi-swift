import Foundation

public final class AppSettingsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Search for app settings which have the `$index` key set to the provided value.
    /// 
    /// Searches only the installations of the calling app, the app whose credentials make the request.
    /// 
    /// You can set the `$index` key using the Update app settings API.
    /// 
    /// <Warning>This API currently requires an organization ID and agent ID for any agent which is installed on the app. This requirement will be removed in a future update.</Warning>
    ///
    /// - Parameter index: Will return all settings which have the `$index` key set to the provided value.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func search(index: String, requestOptions: RequestOptions? = nil) async throws -> SearchAppSettingsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/app-settings/search",
            queryParams: [
                "index": .string(index)
            ],
            requestOptions: requestOptions,
            responseType: SearchAppSettingsResponse.self
        )
    }

    /// Get the settings of the calling app's installation on the agent. The calling app is the app
    /// whose credentials make the request, so this cannot read another app's settings. Returns 404
    /// when the calling app is not installed on the agent. To read another app's settings, use the
    /// app directory `get` endpoint with that app's ID.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(requestOptions: RequestOptions? = nil) async throws -> [String: JSONValue] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/app-settings",
            requestOptions: requestOptions,
            responseType: [String: JSONValue].self
        )
    }

    /// Update the settings of the calling app's installation on the agent. The calling app is the
    /// app whose credentials make the request, so this cannot change another app's settings. To
    /// change another app's settings, use the app directory `install` endpoint with that app's ID.
    /// 
    /// Performs a merge of the provided settings with the existing app settings.
    /// 
    /// - If a new key is provided, it will be added to the app settings.
    /// - If an existing key is provided, it will be updated.
    /// - No keys will be removed.
    /// 
    /// Note that if an array value is provided it will fully replace an existing value as arrays cannot be merged.
    /// 
    /// Returns the full app settings after the merge, including keys that were not in the request. This is the same object that Get app settings returns.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(request: [String: JSONValue], requestOptions: RequestOptions? = nil) async throws -> [String: JSONValue] {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/app-settings",
            body: request,
            requestOptions: requestOptions,
            responseType: [String: JSONValue].self
        )
    }
}