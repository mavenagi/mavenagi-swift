import Foundation

public final class CapabilitiesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Fetch one of an agent's capabilities by its type and reference ID.
    /// 
    /// The response carries the same fields the capability's own API returns, so an Action read
    /// here and an Action read from the Actions API are the same object. Intelligent Fields are the
    /// one exception: their own API also returns the charters referencing the field, which this
    /// endpoint leaves out.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter capabilityType: Which kind of capability to fetch.
    /// - Parameter referenceId: The capability's reference ID, unique within its type and app.
    /// - Parameter appId: The app that owns the capability. Defaults to the calling app, which is what an app
    /// managing its own capabilities wants.
    /// - Parameter variantReferenceId: The agent variant to read an intelligent field through, by reference ID.
    /// Required for an intelligent field on an agent with versioned intelligent fields; a
    /// request that omits it there is rejected with reason `VARIANT_REQUIRED`. Otherwise,
    /// if omitted, the agent's only variant is used, as its snapshot has it. When a variant
    /// is named, its staged edits are included: a field with a staged edit is returned at
    /// that edit, a field created in the variant is returned, and a field deleted in the
    /// variant, whether the delete is staged or already in its snapshot, returns 404.
    /// The other capability types aren't versioned and are the same in every variant,
    /// though a named variant must still exist.
    /// - Parameter variantAppId: The app that owns the agent variant. Defaults to the calling app.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getCapability(capabilityType: String, referenceId: String, appId: String? = nil, variantReferenceId: String? = nil, variantAppId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> CapabilityResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/capabilities/\(capabilityType)/\(referenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }, 
                "variantReferenceId": variantReferenceId.map { .string($0) }, 
                "variantAppId": variantAppId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: CapabilityResponse.self
        )
    }

    /// Change the fields every capability has, whatever kind it is: whether the agent uses it,
    /// its name and its description. Setting `status` is the publish and unpublish operation.
    /// Only the fields present in the request body are changed.
    /// 
    /// An intelligent field's name cannot be changed after creation, so `name` is rejected for
    /// one. An action, trigger or conversation kickoff takes a `name` or `description` only when
    /// it has a `functionBinding`; for one without, the request fails with a 400. The app that
    /// registered such a capability sets its name and description, and registers them again
    /// when it is installed or updated. Settings particular to a kind are changed through that
    /// capability's own API.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter capabilityType: Which kind of capability to update.
    /// - Parameter referenceId: The capability's reference ID, unique within its type and app.
    /// - Parameter appId: The app that owns the capability. Defaults to the calling app.
    /// - Parameter variantReferenceId: The agent variant to stage an intelligent field's status change in, by reference ID.
    /// Required for an intelligent field on an agent with versioned intelligent fields; a
    /// request that omits it there is rejected with reason `VARIANT_REQUIRED`.
    /// The other capability types aren't versioned and are the same in every variant,
    /// though a named variant must still exist.
    /// - Parameter variantAppId: The app that owns the agent variant. Defaults to the calling app.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patchCapability(capabilityType: String, referenceId: String, appId: String? = nil, variantReferenceId: String? = nil, variantAppId: String? = nil, request: Requests.PatchCapabilityByTypeRequest, requestOptions: RequestOptions? = nil) async throws -> CapabilityResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/capabilities/\(capabilityType)/\(referenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }, 
                "variantReferenceId": variantReferenceId.map { .string($0) }, 
                "variantAppId": variantAppId.map { .string($0) }
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: CapabilityResponse.self
        )
    }

    /// Delete one of an agent's capabilities. The agent stops using it, and it stops being
    /// addressable: a later get, patch or delete of the same capability is a 404, and it no longer
    /// appears in search.
    /// 
    /// With `variantReferenceId`, an intelligent field's delete is staged in that variant instead,
    /// and takes effect when the variant is committed. Until then the agent keeps using the field,
    /// and only a later patch or delete through the same variant is a 404.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter capabilityType: Which kind of capability to delete.
    /// - Parameter referenceId: The capability's reference ID, unique within its type and app.
    /// - Parameter appId: The app that owns the capability. Defaults to the calling app.
    /// - Parameter variantReferenceId: The agent variant to stage an intelligent field's delete in, by reference ID.
    /// Required for an intelligent field on an agent with versioned intelligent fields; a
    /// request that omits it there is rejected with reason `VARIANT_REQUIRED`.
    /// The other capability types aren't versioned and are the same in every variant,
    /// though a named variant must still exist.
    /// - Parameter variantAppId: The app that owns the agent variant. Defaults to the calling app.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteCapability(capabilityType: String, referenceId: String, appId: String? = nil, variantReferenceId: String? = nil, variantAppId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/capabilities/\(capabilityType)/\(referenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }, 
                "variantReferenceId": variantReferenceId.map { .string($0) }, 
                "variantAppId": variantAppId.map { .string($0) }
            ],
            requestOptions: requestOptions
        )
    }

    /// Run one of an agent's capabilities once, as a simulation, and return what it produced.
    /// 
    /// The caller supplies everything the capability reads, so it runs in isolation: no
    /// conversation or agent user has to exist first. The capability's app is called with mode
    /// `SIMULATION`. What the app does in that mode is up to the app, and the platform does not
    /// stop it from acting on real systems.
    /// 
    /// A simulated run is not recorded. It returns its result here and never appears in
    /// capability execution search.
    /// 
    /// Actions, conversation kickoffs and event triggers can be simulated today. An event trigger
    /// is given one event the caller describes in full; the event is never stored, and its user
    /// does not have to exist. Intelligent fields cannot be simulated.
    /// 
    /// <Note>**Required permission:** `create:simulations`</Note>
    ///
    /// - Parameter capabilityType: Which kind of capability to simulate. Must match the body's `capabilityType`.
    /// - Parameter referenceId: The capability's reference ID, unique within its type and app.
    /// - Parameter appId: The app that owns the capability. Defaults to the calling app.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func simulateCapability(capabilityType: String, referenceId: String, appId: String? = nil, request: CapabilitySimulationInput, requestOptions: RequestOptions? = nil) async throws -> CapabilitySimulationResult {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/capabilities/\(capabilityType)/\(referenceId)/simulate",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: CapabilitySimulationResult.self
        )
    }

    /// Compare the Function version a capability is bound to with its Function's published
    /// version, and list how the published version's parameters differ from the bound one's.
    /// 
    /// An upgrade is available when the capability is bound, its Function has not been deleted,
    /// and the Function's published version was created after the bound one. Adopt it by patching
    /// the capability's `functionBinding` through its own API, with an Action's
    /// `userFormParameters` in the same request when the parameters change.
    /// 
    /// Only Actions, Triggers and Conversation Kickoffs can be bound to a Function, so any other
    /// type is rejected with a 400.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter capabilityType: Which kind of capability to check.
    /// - Parameter referenceId: The capability's reference ID, unique within its type and app.
    /// - Parameter appId: The app that owns the capability. Defaults to the calling app.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func checkForUpgrade(capabilityType: String, referenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> CapabilityUpgradeCheck {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/capabilities/\(capabilityType)/\(referenceId)/check-for-upgrade",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: CapabilityUpgradeCheck.self
        )
    }

    /// Search an agent's capabilities of every kind at once, newest first by default.
    /// 
    /// Returns the fields every capability shares. Fetch one by its type and reference ID for the
    /// settings particular to its kind.
    /// 
    /// Sorting by `NAME` or `TYPE` instead orders ascending unless `sortDesc` says otherwise;
    /// `sortDesc` overrides the default either way.
    /// 
    /// Deleted capabilities are never returned.
    /// 
    /// Pagination is limited to the first 10,000 matching capabilities: `(page + 1) * size` must
    /// not exceed 10,000, and a request beyond that is rejected with a 400. Add filters to reach
    /// later results.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchCapabilities(request: Requests.CapabilitiesSearchRequest, requestOptions: RequestOptions? = nil) async throws -> CapabilitiesSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/capabilities/search",
            body: request,
            requestOptions: requestOptions,
            responseType: CapabilitiesSearchResponse.self
        )
    }

    /// Search the recorded runs of an agent's capabilities, newest first by default. An execution
    /// is one run of one capability for one subject, with its outcome and timing: an Event
    /// Trigger notifying its app, or a Conversation Kickoff running when a conversation started.
    /// 
    /// Pass a conversation in `subjectIds` to get the executions recorded against it. An
    /// `EVENT_CREATED` trigger records the event as its subject, so pass the event's ID to find
    /// those.
    /// 
    /// Results can trail a run by a few seconds. Executions are searchable for 90 days.
    /// 
    /// Pagination is limited to the first 10,000 matching executions: `(page + 1) * size` must not
    /// exceed 10,000, and a request beyond that is rejected with a 400. Narrow `createdAfter` and
    /// `createdBefore` to reach later results.
    /// 
    /// Each execution includes `message` only when the caller also has `read:conversations`.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchCapabilityExecutions(request: Requests.CapabilityExecutionsSearchRequest, requestOptions: RequestOptions? = nil) async throws -> CapabilityExecutionsSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/capabilities/executions/search",
            body: request,
            requestOptions: requestOptions,
            responseType: CapabilityExecutionsSearchResponse.self
        )
    }
}