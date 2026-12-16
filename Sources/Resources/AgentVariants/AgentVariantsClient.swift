import Foundation

public final class AgentVariantsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Creates a new agent variant, optionally based on an existing variant, or updates it if it already exists.
    /// 
    /// Fork one working variant for each change. Before you fork, search for a variant with no traffic that already holds the change, and stage edits there.
    /// 
    /// If a baseVariantId is provided, the new variant is forked from the specified base variant: it shares the base's configuration and starts with an empty working set. A variant's base is fixed when it is created: an update must pass the same baseVariantId (or omit it, if the variant has no base), and is otherwise rejected.
    /// 
    /// Updating an existing agent variant sets its title and description, clearing the description if the request omits it, and leaves its status unchanged. Updating a deleted one resurrects it in place as an ACTIVE variant, keeping its original ID, creation metadata, and configuration. Creating or resurrecting a variant needs an ACTIVE base (reason `VARIANT_NOT_ACTIVE` otherwise), so resurrect a deleted base variant before its children. Updating an existing variant doesn't, so a retried create still succeeds after its base is archived.
    /// 
    /// Creating or resurrecting a variant is rejected with reason `VARIANT_LIMIT_REACHED` while the agent is at its limit of ACTIVE variants (25 by default; the error message gives the agent's limit). Archived and deleted variants don't count, so archive one to make room. Updating an existing ACTIVE variant isn't limited.
    /// 
    /// The response includes the details of the created or updated agent variant.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createOrUpdate(request: AgentVariantRequest, requestOptions: RequestOptions? = nil) async throws -> AgentVariantResponse {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/agent-variants",
            body: request,
            requestOptions: requestOptions,
            responseType: AgentVariantResponse.self
        )
    }

    /// List all agent variants for an agent
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(request: AgentVariantListRequest, requestOptions: RequestOptions? = nil) async throws -> ListAgentVariantsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/agent-variants/list",
            body: request,
            requestOptions: requestOptions,
            responseType: ListAgentVariantsResponse.self
        )
    }

    /// Search an agent's variants, most recently updated first by default. A variant must match every filter given; omitting `filter` returns every ACTIVE variant.
    /// 
    /// Each result carries the variant's traffic in the agent's latest traffic configuration revision and the number of edits staged in its working set.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func search(request: AgentVariantsSearchRequest, requestOptions: RequestOptions? = nil) async throws -> AgentVariantsSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/agent-variants/search",
            body: request,
            requestOptions: requestOptions,
            responseType: AgentVariantsSearchResponse.self
        )
    }

    /// Retrieve the details of a specific agent variant by its ID
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter variantReferenceId: The referenceId of the agent variant to retrieve.
    /// - Parameter appId: The App ID of the agent variant to get. If not provided the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(variantReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> AgentVariantResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/agent-variants/\(variantReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: AgentVariantResponse.self
        )
    }

    /// Update a specific agent variant's metadata, such as description or status. The request body can include any of the updatable fields.
    /// 
    /// A deleted variant can't be patched (reason `VARIANT_NOT_ACTIVE`). Bring it back with createOrUpdate instead, which resurrects it (its base, if it has one, must be ACTIVE).
    /// 
    /// Setting an archived variant's status back to ACTIVE is rejected with reason `VARIANT_LIMIT_REACHED` while the agent is at its limit of ACTIVE variants.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter variantReferenceId: The referenceId of the agent variant to patch.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patch(variantReferenceId: String, request: Requests.PatchAgentVariantRequest, requestOptions: RequestOptions? = nil) async throws -> AgentVariantResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/agent-variants/\(variantReferenceId)",
            body: request,
            requestOptions: requestOptions,
            responseType: AgentVariantResponse.self
        )
    }

    /// Adds a new traffic configuration revision for the agent in the request context. Traffic
    /// configuration is agent-wide: each rule names the variant it routes to, and the rules
    /// together define how the agent's live traffic is split across its variants.
    /// 
    /// Revisions are never overwritten in place: each call inserts a new revision as the successor to the agent's current one. `expectedRevisionSequence` is required once a revision already exists and acts as a compare-and-swap guard -- it must match the agent's current revision sequence or the call is rejected, ensuring only one caller's update is accepted as the successor to the revision it actually observed.
    /// 
    /// Every rule's variant must be ACTIVE and have no staged edits in its working set (`VARIANT_HAS_STAGED_EDITS`), even at 0%. The rules must route all of the agent's traffic: their percentages sum to 100, so an empty list is rejected. A revision holds only the split; there is no production or default variant, and a read or write that names no variant is rejected while its entity type is versioned (`VARIANT_REQUIRED`).
    /// 
    /// Traffic can be changed only while at least one entity type is versioned for the agent (see the agent's `migrations.versionedEntityTypes`). Otherwise the call is rejected with 501.
    /// 
    /// Shown in Agent Designer as "Traffic Control".
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateTrafficConfig(request: UpdateTrafficConfigRequest, requestOptions: RequestOptions? = nil) async throws -> TrafficConfigResponse {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/agent-variants/traffic-config",
            body: request,
            requestOptions: requestOptions,
            responseType: TrafficConfigResponse.self
        )
    }

    /// Get a specific traffic configuration revision of the agent in the request context.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter trafficConfigReferenceId: The unique identifier of the traffic configuration to retrieve.
    /// - Parameter trafficConfigAppId: The App ID of the traffic configuration to retrieve. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getTrafficConfig(trafficConfigReferenceId: String, trafficConfigAppId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> TrafficConfigResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/agent-variants/traffic-config/\(trafficConfigReferenceId)",
            queryParams: [
                "trafficConfigAppId": trafficConfigAppId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: TrafficConfigResponse.self
        )
    }

    /// Get the traffic configuration currently routing live traffic for the agent in the request context.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getActiveTrafficConfig(requestOptions: RequestOptions? = nil) async throws -> TrafficConfigResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/agent-variants/traffic-config/active",
            requestOptions: requestOptions,
            responseType: TrafficConfigResponse.self
        )
    }

    /// List the traffic configuration revisions of the agent in the request context, newest first by default.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter page: Page number to return, defaults to 0
    /// - Parameter size: The size of the page to return, defaults to 20. Max 1000.
    /// - Parameter sortDesc: Whether to sort descending (newest revision first), defaults to true
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listTrafficConfigs(page: Int? = nil, size: Int? = nil, sortDesc: Bool? = nil, requestOptions: RequestOptions? = nil) async throws -> ListTrafficConfigsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/agent-variants/traffic-configs",
            queryParams: [
                "page": page.map { .int($0) }, 
                "size": size.map { .int($0) }, 
                "sortDesc": sortDesc.map { .bool($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListTrafficConfigsResponse.self
        )
    }

    /// List all working set edits associated with a specific agent variant. Intelligent field and charter edits are paged in `data`; the versioned agent settings staged are in `agentSettingEdits`, outside the page.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter variantReferenceId: The referenceId of the agent variant to retrieve.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listEdits(variantReferenceId: String, request: WorkingSetEditsRequest, requestOptions: RequestOptions? = nil) async throws -> WorkingSetEditsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/agent-variants/\(variantReferenceId)/working-set",
            body: request,
            requestOptions: requestOptions,
            responseType: WorkingSetEditsResponse.self
        )
    }

    /// Get the edit staged for one entity in an agent variant's working set. A 404 means nothing is staged for it. `entityId.type` must be `INTELLIGENT_FIELD` or `CHARTER`; any other type is rejected with a 400. A versioned agent setting's staged edit is read with `getSettingEdit`.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter variantReferenceId: The referenceId of the agent variant.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getEntityEdit(variantReferenceId: String, request: Requests.GetEntityEditByIdRequest, requestOptions: RequestOptions? = nil) async throws -> EntityEditResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/agent-variants/\(variantReferenceId)/working-set/entity",
            body: request,
            requestOptions: requestOptions,
            responseType: EntityEditResponse.self
        )
    }

    /// Get the edit staged for one versioned agent setting in an agent variant's working set, the `getEntityEdit` counterpart for settings. A 404 means nothing is staged for it.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter variantReferenceId: The referenceId of the agent variant.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getSettingEdit(variantReferenceId: String, request: Requests.GetSettingEditRequest, requestOptions: RequestOptions? = nil) async throws -> AgentSettingEdits {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/agent-variants/\(variantReferenceId)/working-set/setting",
            body: request,
            requestOptions: requestOptions,
            responseType: AgentSettingEdits.self
        )
    }

    /// Shows what committing an agent variant's working set would change. For each intelligent field that would change, returns one `IntelligentFieldDiff`, and for each charter one `CharterDiff`: `before` is it as the variant's snapshot has it, and `after` is it once the staged edits are applied. Each list is ordered as `compare` orders it. `agentSettings` holds the versioned agent settings the same way, and is absent when the working set changes none.
    /// 
    /// A field or charter the working set deletes is `deleted`. One created and deleted within the same working set doesn't appear.
    /// 
    /// To read one entity's staged edit, use `getEntityEdit`, or `getSettingEdit` for a versioned agent setting.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter variantReferenceId: The referenceId of the agent variant whose working set to diff.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func diffWorkingSet(variantReferenceId: String, request: Requests.WorkingSetDiffRequest, requestOptions: RequestOptions? = nil) async throws -> WorkingSetDiffResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/agent-variants/\(variantReferenceId)/working-set/diff",
            body: request,
            requestOptions: requestOptions,
            responseType: WorkingSetDiffResponse.self
        )
    }

    /// Discards every edit staged in an agent variant's working set, returning the variant to its
    /// committed configuration. Unrecoverable: the discarded edits are gone.
    /// 
    /// Succeeds with the variant unchanged when the working set is already empty. Published
    /// versions of the affected entities are untouched -- only the staged edits are removed.
    /// 
    /// Pass `expectedWorkingSetRevision` to discard only what you last read: if an edit was staged
    /// since, the request fails with reason `STALE_WORKING_SET` and nothing is discarded. An
    /// empty working set succeeds whatever revision is passed, so resending a discard is safe.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter variantReferenceId: The referenceId of the agent variant whose working set should be discarded.
    /// - Parameter appId: The App ID of the agent variant to discard edits for. If not provided, the ID of the calling app will be used.
    /// - Parameter expectedWorkingSetRevision: The variant's `workingSetRevision` as last read. If given and the working set has changed since, the request is rejected with reason `STALE_WORKING_SET`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func discardEdits(variantReferenceId: String, appId: String? = nil, expectedWorkingSetRevision: Int64? = nil, requestOptions: RequestOptions? = nil) async throws -> AgentVariantResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/agent-variants/\(variantReferenceId)/working-set",
            queryParams: [
                "appId": appId.map { .string($0) }, 
                "expectedWorkingSetRevision": expectedWorkingSetRevision.map { .int64($0) }
            ],
            requestOptions: requestOptions,
            responseType: AgentVariantResponse.self
        )
    }

    /// Delete an agent variant, and every variant forked from it. A deleted variant is marked DELETED, not erased: `createOrUpdate` with the same ID resurrects it with its configuration. Rejected while the variant has live traffic (reason `CANNOT_ARCHIVE_LIVE_VARIANT`) or while any variant forked from it is ACTIVE.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter variantReferenceId: The referenceId of the agent variant to delete.
    /// - Parameter appId: The App ID of the agent variant field to delete. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(variantReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> AgentVariantResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/agent-variants/\(variantReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: AgentVariantResponse.self
        )
    }

    /// Commits the source variant's staged edits: creates a new agent variant, named by `newVariantId`, whose configuration is the source's plus the edits staged in its working set. The source keeps its own configuration. The response describes the new variant.
    /// 
    /// The new variant's base is the source's base, even if that base has since been archived, so it takes the source's place next to the same variants. Its `committedFromVariantId` names the source. It's created in the calling app. By default the source's working set is cleared; pass `clearWorkingSet: false` to keep it.
    /// 
    /// Pass `archiveSource: true` to replace the source: the source is archived in the same transaction that creates the new variant, so either both happen or neither does. The source then no longer counts toward the agent's limit of ACTIVE variants, so a replace succeeds at the limit.
    /// 
    /// To test staged edits, commit with `archiveSource: true` and test the new variant. It has no traffic, so you can stage fixes on it and commit again. Each round then replaces the variant instead of adding one.
    /// 
    /// Mint a new `newVariantId` for each commit. A request naming a variant that already exists, deleted ones included, is rejected, so a resend after a lost response fails with `VARIANT_ALREADY_EXISTS`: read the variant by `newVariantId` to see what the first attempt committed.
    /// 
    /// Rejections:
    /// - `VARIANT_NOT_ACTIVE`: the source is archived or deleted.
    /// - `STALE_WORKING_SET`: `expectedWorkingSetRevision` isn't the source's current `workingSetRevision`. Re-read the working set and retry.
    /// - `WORKING_SET_HAS_UNVERSIONED_EDITS`: the working set holds edits of an entity type or agent setting that isn't versioned for the agent now. This can only happen after Maven turns versioning off for the agent; contact Maven support.
    /// - `NOTHING_TO_COMMIT`: the staged edits don't change the source's configuration.
    /// - `VARIANT_ALREADY_EXISTS`: a variant named `newVariantId` already exists.
    /// - `CANNOT_ARCHIVE_LIVE_VARIANT`: `archiveSource` is true and the source has live traffic, so it can't be archived. Move its traffic elsewhere, or commit without `archiveSource`.
    /// - `VARIANT_LIMIT_REACHED`: the agent is at its limit of ACTIVE variants (25 by default; the error message gives the agent's limit), and the new variant would exceed it. A commit with `archiveSource: true` doesn't add one, so it isn't refused at the limit. Otherwise, archive or delete a variant, then retry.
    /// 
    /// `archiveSource: true` can't be combined with `clearWorkingSet: false` (a 400 with no reason), since the kept edits would be left on an archived variant.
    /// 
    /// Shown in Agent Designer as "Publish".
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter variantReferenceId: The referenceId of the agent variant whose staged edits to commit.
    /// - Parameter appId: The App ID of the agent variant to commit. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func commit(variantReferenceId: String, appId: String? = nil, request: Requests.AgentVariantCommitRequest, requestOptions: RequestOptions? = nil) async throws -> AgentVariantResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/agent-variants/commit/\(variantReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: AgentVariantResponse.self
        )
    }

    /// Compares the intelligent fields, charters and versioned agent settings in two variants' snapshots: what changed going from `fromVariantId`, the baseline, to `toVariantId`, as `git diff <from> <to>` reads. So comparing from a variant's `baseVariantId` to the variant shows what the variant changed. Staged edits aren't included; diff those with `diffWorkingSet`.
    /// 
    /// Each field that differs is one `IntelligentFieldDiff`, and each charter one `CharterDiff`, oldest change first: `before` is it as `fromVariantId` has it and `after` as `toVariantId` has it. `agentSettings` holds every versioned agent setting on each side when any differs, and is absent when none does. A field or charter at a DELETED version counts as absent, so one deleted in `toVariantId` is `deleted`.
    /// 
    /// `entityId` narrows the differences to one intelligent field or charter, and `setting` to one versioned agent setting; naming both is rejected with a 400.
    /// 
    /// Either variant can be archived or deleted. Comparing a variant with itself returns no differences.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func compare(request: AgentVariantCompareRequest, requestOptions: RequestOptions? = nil) async throws -> AgentVariantCompareResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/agent-variants/compare",
            body: request,
            requestOptions: requestOptions,
            responseType: AgentVariantCompareResponse.self
        )
    }
}