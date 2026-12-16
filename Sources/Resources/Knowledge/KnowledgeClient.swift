import Foundation

public final class KnowledgeClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Search knowledge bases
    /// 
    /// Pagination is limited to the first 10,000 matching knowledge bases: `(page + 1) * size` must
    /// not exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to
    /// reach later results.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchKnowledgeBases(request: KnowledgeBaseSearchRequest, requestOptions: RequestOptions? = nil) async throws -> KnowledgeBasesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/knowledge/search",
            body: request,
            requestOptions: requestOptions,
            responseType: KnowledgeBasesResponse.self
        )
    }

    /// Update a knowledge base or create it if it doesn't exist.
    /// 
    /// Every knowledge base this endpoint creates has type `API`. The request has no type field.
    /// 
    /// Creating a knowledge base also opens its first version. To load it, add documents with
    /// `createKnowledgeDocument` and then call `finalizeKnowledgeBaseVersion`. Do not call
    /// `createKnowledgeBaseVersion` right after creating the knowledge base: it fails that first
    /// version and opens a second one. Updating an existing knowledge base does not open a version.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createOrUpdateKnowledgeBase(request: KnowledgeBaseRequest, requestOptions: RequestOptions? = nil) async throws -> KnowledgeBaseResponse {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/knowledge",
            body: request,
            requestOptions: requestOptions,
            responseType: KnowledgeBaseResponse.self
        )
    }

    /// Get an existing knowledge base by its supplied ID
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base to get. All other entity ID fields are inferred from the request.
    /// - Parameter appId: The App ID of the knowledge base to get. If not provided the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getKnowledgeBase(knowledgeBaseReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> KnowledgeBaseResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: KnowledgeBaseResponse.self
        )
    }

    /// Request that a knowledge base refresh itself.
    /// 
    /// Knowledge bases refresh on a schedule determined by the `refreshFrequency` field.
    /// They can also be refreshed on demand by calling this endpoint.
    /// 
    /// If the latest version of the knowledge base is still pending or in progress, the request
    /// fails with a 409 Conflict. Wait for that version to finish, or cancel it first.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base to refresh. All other entity ID fields are inferred from the request.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func refreshKnowledgeBase(knowledgeBaseReferenceId: String, request: KnowledgeBaseRefreshRequest, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)/refresh",
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Cancel an in-progress knowledge base version.
    /// 
    /// If the knowledge base has a version that is currently being ingested, this cancels the
    /// ingestion workflow and sets the version status to CANCELED.
    /// 
    /// An app still refreshing that version finds out on its next write to it: adding or
    /// removing a document on a canceled version is rejected rather than succeeding.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base to cancel ingestion for. All other entity ID fields are inferred from the request.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func cancelKnowledgeBaseVersion(knowledgeBaseReferenceId: String, request: CancelKnowledgeBaseVersionRequest, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)/cancel",
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Rolls the knowledge base back to its previous published version.
    /// 
    /// <Warning>This endpoint is in development and is not supported on every agent yet. Where it
    /// isn't, it returns 404. It also returns 404 when the knowledge base has no earlier published
    /// version to roll back to.</Warning>
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base to roll back. All other entity ID fields are inferred from the request.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func rollbackKnowledgeBaseVersion(knowledgeBaseReferenceId: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)/rollback",
            requestOptions: requestOptions
        )
    }

    /// Update mutable knowledge base fields
    /// 
    /// The `appId` field can be provided to update a knowledge base owned by a different app.
    /// All other fields will overwrite the existing value on the knowledge base only if provided.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base to patch.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patchKnowledgeBase(knowledgeBaseReferenceId: String, request: Requests.KnowledgeBasePatchRequest, requestOptions: RequestOptions? = nil) async throws -> KnowledgeBaseResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)",
            body: request,
            requestOptions: requestOptions,
            responseType: KnowledgeBaseResponse.self
        )
    }

    /// Create a new knowledge base version.
    /// The knowledge base is looked up under the calling app, so these calls can't reach a knowledge base another app created.
    /// 
    /// If an existing version is in progress, then that version will be finalized in an error state.
    /// 
    /// A new knowledge base already has an open first version from `createOrUpdateKnowledgeBase`.
    /// Add the first documents to that version and finalize it. Call this endpoint for later
    /// refreshes. Calling it right after creating the knowledge base leaves the first version `FAILED`.
    /// 
    /// If another version create for the same knowledge base is still in progress, this request may
    /// return 503 with a `Retry-After` header. Nothing is changed in that case, so it is safe to retry.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base to create a version for. All other entity ID fields are inferred from the request.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createKnowledgeBaseVersion(knowledgeBaseReferenceId: String, request: KnowledgeBaseVersionRequest, requestOptions: RequestOptions? = nil) async throws -> KnowledgeBaseVersion {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)/version",
            body: request,
            requestOptions: requestOptions,
            responseType: KnowledgeBaseVersion.self
        )
    }

    /// Finalize the latest knowledge base version. Required to indicate the version is complete. Will throw an exception if the latest version is not in progress.
    /// The knowledge base is looked up under the calling app, so these calls can't reach a knowledge base another app created.
    /// 
    /// A `FULL` version starts empty and replaces the live documents. Finalizing a `FULL` version
    /// with status `SUCCEEDED` (the default when `status` is omitted) succeeds even if no
    /// documents were added to it, and once it is processed the knowledge base has no documents.
    /// A `PARTIAL` version starts from the live version's documents, so finalizing it keeps the
    /// documents it didn't change.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base to finalize a version for. All other entity ID fields are inferred from the request.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func finalizeKnowledgeBaseVersion(knowledgeBaseReferenceId: String, request: FinalizeKnowledgeBaseVersionRequest, requestOptions: RequestOptions? = nil) async throws -> KnowledgeBaseVersion {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)/version/finalize",
            body: request,
            requestOptions: requestOptions,
            responseType: KnowledgeBaseVersion.self
        )
    }

    /// Report refresh progress for an in-progress knowledge base version.
    /// 
    /// Progress is advisory and shown to users while a refresh runs. Each call replaces the
    /// version's entire progress state - no history is kept, only the most recent value is
    /// retained. Will throw an exception if the target version is not in progress.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base to report progress for. All other entity ID fields are inferred from the request.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateKnowledgeBaseVersionProgress(knowledgeBaseReferenceId: String, request: KnowledgeBaseVersionProgressRequest, requestOptions: RequestOptions? = nil) async throws -> KnowledgeBaseVersion {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)/version/progress",
            body: request,
            requestOptions: requestOptions,
            responseType: KnowledgeBaseVersion.self
        )
    }

    /// List all active versions for a knowledge base. Returns the most recent versions first.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base to list versions for. All other entity ID fields are inferred from the request.
    /// - Parameter appId: The App ID of the knowledge base. If not provided the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listKnowledgeBaseVersions(knowledgeBaseReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> KnowledgeBaseVersionsListResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)/versions",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: KnowledgeBaseVersionsListResponse.self
        )
    }

    /// Search knowledge documents
    /// 
    /// Pagination is limited to the first 10,000 matching knowledge documents: `(page + 1) * size`
    /// must not exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter
    /// to reach later results.
    /// 
    /// <Note>**Required permission:** `read:documents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchKnowledgeDocuments(request: KnowledgeDocumentSearchRequest, requestOptions: RequestOptions? = nil) async throws -> KnowledgeDocumentsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/knowledge/documents/search",
            body: request,
            requestOptions: requestOptions,
            responseType: KnowledgeDocumentsResponse.self
        )
    }

    /// Create or update a knowledge document. Requires an existing knowledge base with an in progress version.
    /// Will throw an exception if the latest version is not in progress.
    /// The knowledge base is looked up under the calling app, so these calls can't reach a knowledge base another app created.
    /// 
    /// <Tip>
    /// This API maintains document version history. If for the same reference ID none of the `title`, `text`, `sourceUrl`, `metadata` fields
    /// have changed, a new document version will not be created. The existing version will be reused.
    /// </Tip>
    /// 
    /// <Note>**Required permission:** `create:documents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base to create a document for. All other entity ID fields are inferred from the request.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createKnowledgeDocument(knowledgeBaseReferenceId: String, request: KnowledgeDocumentRequest, requestOptions: RequestOptions? = nil) async throws -> KnowledgeDocumentResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)/document",
            body: request,
            requestOptions: requestOptions,
            responseType: KnowledgeDocumentResponse.self
        )
    }

    /// Delete knowledge document from a specific version.
    /// Requires an existing knowledge base with an in progress version of type PARTIAL. Will throw an exception if the version is not in progress.
    /// The knowledge base is looked up under the calling app, so these calls can't reach a knowledge base another app created.
    /// 
    /// <Note>**Required permission:** `delete:documents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base that contains the document to delete. All other entity ID fields are inferred from the request
    /// - Parameter knowledgeDocumentReferenceId: The reference ID of the knowledge document to delete. All other entity ID fields are inferred from the request.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteKnowledgeDocument(knowledgeBaseReferenceId: String, knowledgeDocumentReferenceId: String, request: KnowledgeDeleteRequest, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)/\(knowledgeDocumentReferenceId)/document",
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Get a knowledge document by its supplied version and document IDs. Response includes document content in markdown format.
    /// 
    /// The path takes the reference ID of a knowledge base version, not of the knowledge base.
    /// `searchKnowledgeDocuments` returns it as `knowledgeBaseVersionId.referenceId` when the
    /// document has one.
    /// 
    /// <Note>**Required permission:** `read:documents`</Note>
    ///
    /// - Parameter knowledgeBaseVersionReferenceId: The reference ID of the knowledge base version that contains the document. All other entity ID fields are inferred from the request.
    /// - Parameter knowledgeDocumentReferenceId: The reference ID of the knowledge document to get. All other entity ID fields are inferred from the request.
    /// - Parameter knowledgeBaseVersionAppId: The App ID of the knowledge base version.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getKnowledgeDocument(knowledgeBaseVersionReferenceId: String, knowledgeDocumentReferenceId: String, knowledgeBaseVersionAppId: String, requestOptions: RequestOptions? = nil) async throws -> KnowledgeDocumentResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/knowledge/versions/\(knowledgeBaseVersionReferenceId)/documents/\(knowledgeDocumentReferenceId)",
            queryParams: [
                "knowledgeBaseVersionAppId": .string(knowledgeBaseVersionAppId)
            ],
            requestOptions: requestOptions,
            responseType: KnowledgeDocumentResponse.self
        )
    }

    /// Update mutable knowledge document fields that can be set independently of a knowledge base version.
    /// 
    /// Unlike `getKnowledgeDocument`, the path takes the knowledge base's reference ID, not a
    /// version's. The document is looked up in the knowledge base's live version, so a document
    /// that is only in a version still in progress is not found.
    /// 
    /// For any changes in document content see the `createKnowledgeBaseVersion` and `createKnowledgeDocument` endpoints.
    /// 
    /// The `knowledgeBaseAppId` field can be provided to update a knowledge document in a knowledge base owned by a different app.
    /// All other fields will overwrite the existing value on the knowledge document only if provided.
    /// 
    /// <Note>**Required permission:** `edit:documents`</Note>
    ///
    /// - Parameter knowledgeBaseReferenceId: The reference ID of the knowledge base to patch.
    /// - Parameter knowledgeDocumentReferenceId: The reference ID of the knowledge document to patch.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patchKnowledgeDocument(knowledgeBaseReferenceId: String, knowledgeDocumentReferenceId: String, request: Requests.KnowledgeDocumentPatchRequest, requestOptions: RequestOptions? = nil) async throws -> KnowledgeDocumentResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/knowledge/\(knowledgeBaseReferenceId)/\(knowledgeDocumentReferenceId)/document",
            body: request,
            requestOptions: requestOptions,
            responseType: KnowledgeDocumentResponse.self
        )
    }
}