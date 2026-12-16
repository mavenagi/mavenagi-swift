import Foundation

public final class AppDirectoryClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists apps available to install on the agent, with filtering and pagination. Each result is a
    /// summary: `get` returns the app's full description, settings schema and instructions.
    /// 
    /// <Note>**Required permission:** `read:apps`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func search(request: DirectoryAppsSearchRequest, requestOptions: RequestOptions? = nil) async throws -> AppsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/directory/search",
            body: request,
            requestOptions: requestOptions,
            responseType: AppsResponse.self
        )
    }

    /// Searches the Functions of the apps that `search` shows to the agent. Use it to find a
    /// Function to bind an action to.
    /// 
    /// Each result is a Function that has a published version, in an ACTIVE state, in an app that
    /// is not archived. Drafts, deleted Functions and INACTIVE Functions are not returned. Results
    /// are newest first by default.
    /// 
    /// Only a Function whose `functionType` is `ACTION` can run an action. To return only those,
    /// set `filter.functionTypes` to `[ACTION]`.
    /// 
    /// To bind an action to a result, the Function's app must be installed on the agent. If
    /// `installed` is `NOT_INSTALLED`, install the app with `install` first. Then create an action
    /// with `functionBinding.functionId` set to the result's `functionId` and
    /// `functionBinding.versionId` set to its `publishedVersionId`. The action's parameters must
    /// match the version's: read them, and the code, with `getFunction`.
    /// 
    /// <Note>**Required permission:** `read:apps`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchFunctions(request: DirectoryFunctionsSearchRequest, requestOptions: RequestOptions? = nil) async throws -> DirectoryFunctionsSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/directory/functions/search",
            body: request,
            requestOptions: requestOptions,
            responseType: DirectoryFunctionsSearchResponse.self
        )
    }

    /// Gets a Function of an app that `search` shows to the agent, with its published version, that
    /// version's parameters and code included. Returns 404 for a Function that `searchFunctions`
    /// does not return. Older versions and drafts are not returned.
    /// 
    /// <Note>**Required permission:** `read:apps`</Note>
    ///
    /// - Parameter appId: The app that owns the Function (`functionId.appId`).
    /// - Parameter functionReferenceId: The Function's reference ID (`functionId.referenceId`).
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getFunction(appId: String, functionReferenceId: String, requestOptions: RequestOptions? = nil) async throws -> DirectoryFunction {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/directory/\(appId)/functions/\(functionReferenceId)",
            requestOptions: requestOptions,
            responseType: DirectoryFunction.self
        )
    }

    /// Gets an app and its installation status for the agent.
    /// 
    /// Before installing, read `installationInstructions` for what to gather and set up first, and
    /// `settingsSchema` for the settings `install` takes.
    /// 
    /// `settings` returns each `HIDDEN` or `PARTIALLY_VISIBLE` entry as a secret reference
    /// (`<kid>:<nonce>:<mac>`), not the secret. The reference is new on every read, so a value that
    /// differs between two reads does not mean that the secret changed or leaked.
    /// 
    /// Installing is often not the last step. Once the app is installed:
    /// 
    /// 1. Follow `instructions`, the app's post-install steps, filled in for this agent. They can
    ///    name changes to make in the other system, such as a webhook to add.
    /// 2. Each `settingsSchema` entry of type `oauth`, including one nested in a `section`, needs a
    ///    person to sign in to the other system, which the API cannot do. Ask someone with access to
    ///    it to open the agent in Agent Designer, go to **Apps**, open this app and click
    ///    **Connect**. Its value sits at the same path in `settings` as the entry in the schema:
    ///    `settings.<key>`, or `settings.<section key>.<key>` inside a section. It is connected once
    ///    that value has an `accessToken` (returned redacted). `status.ok: false` means the
    ///    connection failed and needs **Reconnect**; a missing value means it was never connected.
    ///    Connecting re-runs the app's postInstall hook.
    /// 3. An app that imports knowledge creates knowledge bases under its own `appId`, often only
    ///    once its connection works. Find them with `knowledge.searchKnowledgeBases`, request body
    ///    `{"filter": {"appIds": [appId]}}`. Check each import with
    ///    `knowledge.listKnowledgeBaseVersions`: pass the returned `knowledgeBaseId.referenceId` as
    ///    `knowledgeBaseReferenceId` and the same `appId`. `IN_PROGRESS` is still running,
    ///    `SUCCEEDED` is done, `FAILED` needs a look, and `CANCELED` was stopped by a cancel request.
    ///    Both calls need `read:agents`, which a caller holding only app permissions lacks.
    /// 
    /// <Note>**Required permission:** `read:apps`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(appId: String, requestOptions: RequestOptions? = nil) async throws -> MarketplaceAppDetail {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/directory/\(appId)",
            requestOptions: requestOptions,
            responseType: MarketplaceAppDetail.self
        )
    }

    /// Installs the app on the agent, or updates settings for an existing installation. Runs the
    /// app's preInstall hook first: the app may store different settings than the ones sent, or
    /// reject them with a 400. When the app names the rejected settings, the 400's `reason` is
    /// `INVALID_SETTINGS` and its `fieldErrors` name each one; otherwise it has no `reason`. If the app returned settings and the stored settings changed while
    /// the hook ran, answers 409; reload them and retry. Re-runs the postInstall lifecycle hook on
    /// each call. Returns the app as `get` does once the install is
    /// done, with its settings and post-install `instructions` filled in for the agent.
    /// 
    /// The app may not work yet. Finish its setup as `get` describes: follow `instructions`, hand
    /// each `oauth` setting to a person to connect in Agent Designer, and check any knowledge
    /// import.
    /// 
    /// <Note>**Required permission:** `install:apps`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func install(appId: String, request: InstallDirectoryAppRequest, requestOptions: RequestOptions? = nil) async throws -> MarketplaceAppDetail {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/directory/\(appId)/install",
            body: request,
            requestOptions: requestOptions,
            responseType: MarketplaceAppDetail.self
        )
    }

    /// Uninstalls the app from the agent, and deletes the actions and triggers it created.
    /// 
    /// <Note>**Required permission:** `install:apps`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func uninstall(appId: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/directory/\(appId)/install",
            requestOptions: requestOptions
        )
    }

    /// Gets a url for downloading a file app setting.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getSettingDownloadUrl(appId: String, settingsKey: String, requestOptions: RequestOptions? = nil) async throws -> GetDirectoryAppSettingDownloadUrlResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/directory/\(appId)/settings/\(settingsKey)",
            requestOptions: requestOptions,
            responseType: GetDirectoryAppSettingDownloadUrlResponse.self
        )
    }

    /// Gets a presigned url for uploading a file app setting before installation.
    /// Upload the file by sending its bytes in an HTTP PUT to the returned url.
    /// The file must be a PNG, JPEG, SVG or web font of at most 2 MB. Once uploaded, it is read back
    /// as the key's value, including for a key that was cleared. That value, like the returned
    /// download URL, serves the file as a download. An `<img>` element or a CSS `@font-face` rule
    /// shows it, but a browser that opens the URL directly downloads the file and does not show it.
    /// 
    /// `settingsKey` is the setting's full path in the app's settings schema. For an image inside a
    /// `section`, join the section's key and the image's key with a dot, such as `branding.logo`.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getSettingUploadUrl(appId: String, settingsKey: String, request: Requests.GetAppSettingUploadUrlRequest, requestOptions: RequestOptions? = nil) async throws -> GetDirectoryAppSettingUploadUrlResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/directory/\(appId)/settings/\(settingsKey)/upload-url",
            body: request,
            requestOptions: requestOptions,
            responseType: GetDirectoryAppSettingUploadUrlResponse.self
        )
    }
}