import Foundation

public final class AppsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Create an app your organization owns, or replace one it already owns: every field the request
    /// leaves out is cleared. To change only some fields, use `patch`. Send `categories`,
    /// `capabilities`, `links` and `settingsSchema` every time, as `[]` when the app has none.
    /// 
    /// App IDs are unique across Maven, so an ID another organization uses, or a deleted app used, is a
    /// 409. Requesting a permission you don't hold is a 403.
    /// 
    /// A new app is in development: only your organization can see it in the app directory, and install
    /// it on its agents with the app directory's install (`POST /v1/directory/{appId}/install`). Its code
    /// runs as Functions, which you add with the Functions API. This API can't make the app public or
    /// share it with other organizations. To set the app's logo, use `getLogoUploadUrl`.
    /// 
    /// It can also replace an app with a hosted deployment, made in App Studio. The app keeps its
    /// deployment. It can't change the permissions of an app other organizations can install, because
    /// the change would reach them with no consent (409).
    /// 
    /// <Note>**Required permission:** `edit:apps`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createOrUpdate(request: AppRequest, requestOptions: RequestOptions? = nil) async throws -> AppResponse {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/apps",
            body: request,
            requestOptions: requestOptions,
            responseType: AppResponse.self
        )
    }

    /// Get an app your organization owns, as `createOrUpdate` and `patch` return it. An app your
    /// organization doesn't own, or that doesn't exist, is a 403. A deleted app is a 403 too, so to
    /// confirm a delete, check that `search` no longer lists the app.
    /// 
    /// <Note>**Required permission:** `read:apps`</Note>
    ///
    /// - Parameter appId: The ID of the app.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(appId: String, requestOptions: RequestOptions? = nil) async throws -> App {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/apps/\(appId)",
            requestOptions: requestOptions,
            responseType: App.self
        )
    }

    /// Change some fields of an app your organization owns. Fields the request leaves out keep their
    /// values. Set a text field to null to clear it; send `[]` to empty a list.
    /// 
    /// An app your organization doesn't own, or that doesn't exist, is a 403. Requesting a permission
    /// you don't hold is a 403. It can also change an app with a hosted deployment, made in App Studio.
    /// The app keeps its deployment. It can't change the permissions of an app other organizations can
    /// install, because the change would reach them with no consent (409).
    /// 
    /// <Note>**Required permission:** `edit:apps`</Note>
    ///
    /// - Parameter appId: The ID of the app to change.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patch(appId: String, request: AppPatchRequest, requestOptions: RequestOptions? = nil) async throws -> AppResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/apps/\(appId)",
            body: request,
            requestOptions: requestOptions,
            responseType: AppResponse.self
        )
    }

    /// Search the apps your organization owns, newest first unless `sortDesc` is false, with how many
    /// agents each is installed on. Includes each agent's own app, which holds that agent's Functions.
    /// Each result is a summary: `get` returns the app's full description, settings schema and
    /// instructions.
    /// 
    /// <Note>**Required permission:** `read:apps`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func search(request: AppsSearchRequest, requestOptions: RequestOptions? = nil) async throws -> AppsSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/apps/search",
            body: request,
            requestOptions: requestOptions,
            responseType: AppsSearchResponse.self
        )
    }

    /// Delete an app your organization owns. An app your organization doesn't own, or that doesn't exist,
    /// is a 403.
    /// 
    /// An app that is still installed on any agent can't be deleted: uninstall it everywhere first, or
    /// the request fails with a 409. Its `installCount` says how many agents have it, and the app
    /// directory shows whether a given agent does; uninstall it from each with the app directory's
    /// uninstall (`DELETE /v1/directory/{appId}/install`). That includes agents in other organizations
    /// an app is public or shared with, which only those organizations can uninstall.
    /// 
    /// <Note>**Required permission:** `edit:apps`</Note>
    ///
    /// - Parameter appId: The ID of the app to delete.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(appId: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/apps/\(appId)",
            requestOptions: requestOptions
        )
    }

    /// Get a URL to upload the logo of an app your organization owns. Upload the file with an HTTP PUT
    /// of its bytes to `uploadUrl`, with the `Content-Type` and `Content-Length` of this request and
    /// the header `x-ms-blob-type: BlockBlob`. Some storage needs that header, and all storage accepts
    /// it. The file must be a PNG, JPEG or SVG of at most 2 MB. The upload replaces the app's logo
    /// immediately: no other call is necessary. The upload URL is valid for a short time only.
    /// 
    /// `logoUrl` returns only a PNG, JPEG or SVG of at most 2 MB. If you upload a different file, the
    /// app has no logo. `logoUrl` serves the file as a download. An `<img>` element shows it, but a
    /// browser that opens the URL directly downloads the file and does not show it.
    /// 
    /// `get`, `createOrUpdate` and `patch` return the logo as `logoUrl`. When the app has no logo,
    /// `logoUrl` is not set. To remove the logo, use `deleteLogo`. This endpoint and `deleteLogo` also
    /// work on an app with a hosted deployment, made in App Studio.
    /// 
    /// An app your organization doesn't own, or that doesn't exist, is a 403. A different file type, or
    /// a file larger than 2 MB, is a 400.
    /// 
    /// <Note>**Required permission:** `edit:apps`</Note>
    ///
    /// - Parameter appId: The ID of the app.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getLogoUploadUrl(appId: String, request: Requests.AppLogoUploadUrlRequest, requestOptions: RequestOptions? = nil) async throws -> AppLogoUploadUrlResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/apps/\(appId)/logo/upload-url",
            body: request,
            requestOptions: requestOptions,
            responseType: AppLogoUploadUrlResponse.self
        )
    }

    /// Remove the logo of an app your organization owns. After this, `get` returns no `logoUrl`. An app
    /// with no logo is not an error. An app your organization doesn't own, or that doesn't exist, is a
    /// 403.
    /// 
    /// <Note>**Required permission:** `edit:apps`</Note>
    ///
    /// - Parameter appId: The ID of the app.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteLogo(appId: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/apps/\(appId)/logo",
            requestOptions: requestOptions
        )
    }
}