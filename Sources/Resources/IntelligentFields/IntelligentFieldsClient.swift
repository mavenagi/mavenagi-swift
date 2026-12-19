import Foundation

public final class IntelligentFieldsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Create a new intelligent field, or replace it if one already exists with the same
    /// `fieldId.referenceId`. Intelligent fields hold LLM-generated values computed for
    /// entities such as conversations.
    /// 
    /// To list an agent's fields, or read one, use the capabilities `searchCapabilities` and
    /// `getCapability` endpoints with capability type `INTELLIGENT_FIELD`.
    /// 
    /// New fields are created with `status: INACTIVE` and are not evaluated until activated
    /// with the patch endpoint. A new field created in a `variantId` starts `ACTIVE` instead,
    /// since it is evaluated only once that variant is published and given traffic; it starts
    /// `INACTIVE` while the agent is at its limit of active fields. `definition` is limited
    /// to 5,000 characters.
    /// 
    /// A replace must keep the field's `validationType`, or it is rejected with reason
    /// `INTELLIGENT_FIELD_TYPE_CHANGED`; one that names a `variantId` keeps the type as that
    /// variant has it. To use a different type, create a new field. A deleted field may be
    /// recreated with any type (for a variant write, one deleted in that variant), but the
    /// values it computed before the delete keep their old type and drop out of analytics for
    /// the new one. A replace may change the field's `name`.
    /// 
    /// The response is the saved field. Report its `fieldId` to whoever asked for the field: a
    /// charter precondition, a patch, or a later read names the field by that ID.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createOrUpdate(request: IntelligentFieldRequest, requestOptions: RequestOptions? = nil) async throws -> IntelligentFieldResponse {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/intelligent-fields",
            body: request,
            requestOptions: requestOptions,
            responseType: IntelligentFieldResponse.self
        )
    }

    /// Deprecated. Use `GET /v1/capabilities/INTELLIGENT_FIELD/{referenceId}`, which reads any
    /// kind of capability the same way. It does not carry `referencingCharters`; search
    /// charters to find the ones that reference a capability.
    /// 
    /// Get an intelligent field by its supplied ID
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter fieldReferenceId: The reference ID of the intelligent field to get. All other entity ID fields are inferred from the request.
    /// - Parameter appId: The App ID of the intelligent field to get. If not provided the ID of the calling app will be used.
    /// - Parameter variantReferenceId: The agent variant reference ID to resolve the intelligent field's version through.
    /// Required on an agent with versioned intelligent fields; a request that omits it there
    /// is rejected with reason `VARIANT_REQUIRED`. Otherwise, if omitted, the agent's only
    /// variant is used, as its snapshot has it. When a variant is named, its staged edits
    /// are included: a field with a staged edit is returned at that edit, a field created in
    /// the variant is returned, and a field deleted in the variant, whether the delete is
    /// staged or already in its snapshot, returns 404.
    /// - Parameter variantAppId: The App ID of the agent variant reference. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(fieldReferenceId: String, appId: String? = nil, variantReferenceId: String? = nil, variantAppId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> IntelligentFieldDetailResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/intelligent-fields/\(fieldReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }, 
                "variantReferenceId": variantReferenceId.map { .string($0) }, 
                "variantAppId": variantAppId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: IntelligentFieldDetailResponse.self
        )
    }

    /// Update the mutable properties of an intelligent field. Only the properties present in
    /// the request body are changed.
    /// 
    /// This is also how a field is activated and deactivated: set `status` to `ACTIVE` to
    /// start evaluating it, or `INACTIVE` to stop. `name`, `entityType`, and `validationType`
    /// cannot be changed after creation.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter fieldReferenceId: The reference ID of the intelligent field to patch.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patch(fieldReferenceId: String, request: Requests.IntelligentFieldPatchRequest, requestOptions: RequestOptions? = nil) async throws -> IntelligentFieldResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/intelligent-fields/\(fieldReferenceId)",
            body: request,
            requestOptions: requestOptions,
            responseType: IntelligentFieldResponse.self
        )
    }

    /// Deprecated. Use `DELETE /v1/capabilities/INTELLIGENT_FIELD/{referenceId}`, which
    /// deletes any kind of capability the same way. That endpoint returns no body.
    /// 
    /// Soft delete an intelligent field. Only INACTIVE fields can be deleted.
    /// 
    /// Deleted fields are excluded from search results, and getting one by ID returns 404.
    /// Creating a field with the same referenceId as a deleted field reclaims it: the field keeps
    /// its identity and entityType, every other setting comes from the request, and it gets the
    /// status a new field gets.
    /// 
    /// Deleted fields cannot be modified.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter fieldReferenceId: The reference ID of the intelligent field to delete.
    /// - Parameter appId: The App ID of the intelligent field to delete. If not provided, the ID of the calling app will be used.
    /// - Parameter variantReferenceId: The agent variant to stage the delete in, by reference ID. Required on an agent with versioned intelligent fields; a delete that omits it there is rejected with reason `VARIANT_REQUIRED`.
    /// - Parameter variantAppId: The App ID of the agent variant reference for the intelligent field to delete. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(fieldReferenceId: String, appId: String? = nil, variantReferenceId: String? = nil, variantAppId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> IntelligentFieldResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/intelligent-fields/\(fieldReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }, 
                "variantReferenceId": variantReferenceId.map { .string($0) }, 
                "variantAppId": variantAppId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: IntelligentFieldResponse.self
        )
    }

    /// Search the values that have been computed for intelligent fields, across entities.
    /// Supports filtering by properties of the field, by target entity, and by when the
    /// value was computed.
    /// 
    /// Values only exist for fields that were ACTIVE when the entity was evaluated, so a
    /// newly activated field returns nothing until evaluation has run.
    /// 
    /// A field can be evaluated again as a conversation goes on, and every successful evaluation is
    /// returned here, not only the latest. A conversation's `analysis.intelligentFieldValues` shows only the latest
    /// value for each field; use `createdAfter` and `createdBefore` to see how it changed.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchValues(request: IntelligentFieldValueSearchRequest, requestOptions: RequestOptions? = nil) async throws -> IntelligentFieldValueSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/intelligent-fields/values/search",
            body: request,
            requestOptions: requestOptions,
            responseType: IntelligentFieldValueSearchResponse.self
        )
    }
}