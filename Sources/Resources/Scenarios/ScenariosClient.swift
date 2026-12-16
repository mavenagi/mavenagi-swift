import Foundation

public final class ScenariosClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Create a scenario owned by the calling app, or rename it if it already exists. A scenario
    /// is one test of an agent, and the app that owns the suite it runs in runs it. An agent can
    /// have at most 6,500 scenarios, not counting deleted ones; creating one more returns 400.
    /// 
    /// Only the name is set here; use patch to change the description, behavior, expected
    /// outcome, data, suites or status. A new scenario starts `INACTIVE` with none of them set
    /// and in no suites, and renaming an existing scenario keeps everything else.
    /// 
    /// Recreating a deleted scenario creates a new scenario under the same reference ID:
    /// `INACTIVE`, with no description, empty data, and in no suites.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createOrUpdate(request: ScenarioRequest, requestOptions: RequestOptions? = nil) async throws -> Scenario {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/scenarios",
            body: request,
            requestOptions: requestOptions,
            responseType: Scenario.self
        )
    }

    /// Get a scenario by its reference ID. A deleted scenario returns 404.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter scenarioReferenceId: The reference ID of the scenario to get. All other entity ID fields are inferred from the request.
    /// - Parameter appId: The App ID of the scenario to get. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(scenarioReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> Scenario {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/scenarios/\(scenarioReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: Scenario.self
        )
    }

    /// Update a scenario's mutable fields. Only the fields present in the request body change. A
    /// missing or deleted scenario returns 404.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter scenarioReferenceId: The reference ID of the scenario to patch.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patch(scenarioReferenceId: String, request: Requests.ScenarioPatchRequest, requestOptions: RequestOptions? = nil) async throws -> Scenario {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/scenarios/\(scenarioReferenceId)",
            body: request,
            requestOptions: requestOptions,
            responseType: Scenario.self
        )
    }

    /// Delete a scenario. Only an `INACTIVE` scenario can be deleted; set an `ACTIVE` scenario
    /// to `INACTIVE` first.
    /// 
    /// The scenario is soft deleted: its status becomes `DELETED`, it is excluded from search
    /// results, and getting it returns 404. Creating a scenario with the same reference ID
    /// creates a new one.
    /// 
    /// Deleted scenarios cannot be modified.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter scenarioReferenceId: The reference ID of the scenario to delete.
    /// - Parameter appId: The App ID of the scenario to delete. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(scenarioReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/scenarios/\(scenarioReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions
        )
    }

    /// Search the agent's scenarios. Deleted scenarios are never returned. Results are ordered
    /// by the `sort` field (defaults to CreatedAt). Use `sortDesc` to control direction
    /// (defaults to descending).
    /// 
    /// Pagination is limited to the first 10,000 matching scenarios: `(page + 1) * size` must not
    /// exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to reach
    /// later results.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func search(request: ScenarioSearchRequest, requestOptions: RequestOptions? = nil) async throws -> ScenarioSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/scenarios/search",
            body: request,
            requestOptions: requestOptions,
            responseType: ScenarioSearchResponse.self
        )
    }

    /// Create a scenario suite, or rename it if it already exists. A suite is a named group of
    /// scenarios; a scenario joins a suite through its own `suiteIds`. An agent can have at most
    /// 40 suites, not counting deleted ones; creating one more returns 400.
    /// 
    /// The app that owns a suite runs its scenarios, so create a suite under the app that should
    /// run it, which may not be the calling app. To have Maven run a suite's scenarios, create it
    /// with `appId` `magi`. Creating a suite under an app the agent's allowed runners don't
    /// include returns 400.
    /// 
    /// Only the name is set here; use patch to change the description, setup, data or status. A
    /// new suite starts `ACTIVE` with no description, no setup and empty data, and renaming an
    /// existing suite keeps everything else. The setup is `conversationSetup`
    /// (`ScenarioConversationSetup`: tags, metadata, response config, charter evaluation,
    /// `actionMocks` and `defaultActionBehavior`) and `userSetup`.
    /// 
    /// Recreating a deleted suite creates a new suite under the same reference ID: `ACTIVE`,
    /// with no description, no setup, empty data, and no scenarios.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createOrUpdateSuite(request: ScenarioSuiteRequest, requestOptions: RequestOptions? = nil) async throws -> ScenarioSuite {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/scenarios/suites",
            body: request,
            requestOptions: requestOptions,
            responseType: ScenarioSuite.self
        )
    }

    /// Update a scenario suite's mutable fields. Only the fields present in the request body
    /// change. A missing or deleted suite returns 404.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter suiteReferenceId: The reference ID of the suite to patch.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patchSuite(suiteReferenceId: String, request: Requests.ScenarioSuitePatchRequest, requestOptions: RequestOptions? = nil) async throws -> ScenarioSuite {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/scenarios/suites/\(suiteReferenceId)",
            body: request,
            requestOptions: requestOptions,
            responseType: ScenarioSuite.self
        )
    }

    /// Get a scenario suite by its reference ID. A deleted suite returns 404.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter suiteReferenceId: The reference ID of the suite to get. All other entity ID fields are inferred from the request.
    /// - Parameter appId: The App ID of the suite to get. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getSuite(suiteReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ScenarioSuite {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/scenarios/suites/\(suiteReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ScenarioSuite.self
        )
    }

    /// Delete a scenario suite. Only an `INACTIVE` suite can be deleted; set an `ACTIVE` suite
    /// to `INACTIVE` first.
    /// 
    /// The suite is soft deleted: its status becomes `DELETED`, it is excluded from search
    /// results, and getting it returns 404. Its scenarios are kept and no longer list it in
    /// their `suiteIds`. Creating a suite with the same reference ID creates a new one.
    /// 
    /// Deleted suites cannot be modified.
    /// 
    /// <Note>**Required permission:** `edit:agents`</Note>
    ///
    /// - Parameter suiteReferenceId: The reference ID of the suite to delete.
    /// - Parameter appId: The App ID of the suite to delete. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteSuite(suiteReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/scenarios/suites/\(suiteReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions
        )
    }

    /// Search the agent's scenario suites. Deleted suites are never returned. Results are
    /// ordered by the `sort` field (defaults to CreatedAt). Use `sortDesc` to control direction
    /// (defaults to descending).
    /// 
    /// Pagination is limited to the first 10,000 matching scenario suites: `(page + 1) * size` must
    /// not exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to
    /// reach later results.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchSuites(request: ScenarioSuiteSearchRequest, requestOptions: RequestOptions? = nil) async throws -> ScenarioSuiteSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/scenarios/suites/search",
            body: request,
            requestOptions: requestOptions,
            responseType: ScenarioSuiteSearchResponse.self
        )
    }

    /// Start a run of scenarios. A run has at most 6,500 results, all `PENDING` at first. Its
    /// deadline is an hour after it starts for every 100 results, at least one hour, and results
    /// still open then become `TIMED_OUT`.
    /// 
    /// An agent can have only a few runs open at once. Starting another returns 400 until one
    /// completes; repeating the start of a run that already exists still returns it.
    /// 
    /// A run's conversations call each action's app as usual, unless the suite's setup mocks the
    /// action. That app may change real systems, so mock each action that writes, or set the
    /// suite's `defaultActionBehavior` to a `fixedResponse` (see `conversationSetup` on
    /// patchSuite).
    /// 
    /// `targets` names suites to run in: the run gets one result per scenario and suite. A target
    /// with no `scenarioIds` runs the suite's `ACTIVE` scenarios. A scenario named in
    /// `scenarioIds` runs whatever its status, and must be in the target's suite. A scenario never
    /// runs twice in the same suite in one run, however it was named. The app that owns a
    /// result's suite runs it and reports on it with patchResult.
    /// 
    /// A run of an empty suite has no results and completes at once. A scenario deleted while the
    /// run is open gets an `ERROR` result.
    /// 
    /// <Note>**Required permission:** `create:simulations`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func startRun(request: ScenarioRunRequest, requestOptions: RequestOptions? = nil) async throws -> ScenarioRun {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/scenarios/runs",
            body: request,
            requestOptions: requestOptions,
            responseType: ScenarioRun.self
        )
    }

    /// Get a scenario run by its reference ID, with its result counts.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter runReferenceId: The reference ID of the run to get. All other entity ID fields are inferred from the request.
    /// - Parameter appId: The App ID of the run to get. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getRun(runReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ScenarioRun {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/scenarios/runs/\(runReferenceId)",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ScenarioRun.self
        )
    }

    /// Cancel an open scenario run: it starts no more scenarios, every result still `PENDING` or
    /// `RUNNING` gets an `ERROR` result, and the run becomes `CANCELLED`. Cancelling a run that is
    /// already `COMPLETED` or `CANCELLED` returns it unchanged.
    /// 
    /// <Note>**Required permission:** `create:simulations`</Note>
    ///
    /// - Parameter runReferenceId: The reference ID of the run to cancel. All other entity ID fields are inferred from the request.
    /// - Parameter appId: The App ID of the run to cancel. If not provided, the ID of the calling app will be used.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func cancelRun(runReferenceId: String, appId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ScenarioRun {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/scenarios/runs/\(runReferenceId)/cancel",
            queryParams: [
                "appId": appId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ScenarioRun.self
        )
    }

    /// Search the agent's scenario runs. Results are ordered by the `sort` field (defaults to
    /// CreatedAt). Use `sortDesc` to control direction (defaults to descending).
    /// 
    /// Pagination is limited to the first 10,000 matching scenario runs: `(page + 1) * size` must
    /// not exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to
    /// reach later results.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchRuns(request: ScenarioRunSearchRequest, requestOptions: RequestOptions? = nil) async throws -> ScenarioRunSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/scenarios/runs/search",
            body: request,
            requestOptions: requestOptions,
            responseType: ScenarioRunSearchResponse.self
        )
    }

    /// Search the agent's scenario results: the results of a run, or the history of a
    /// scenario across runs. Results are ordered by the `sort` field (defaults to CreatedAt). Use
    /// `sortDesc` to control direction (defaults to descending).
    /// 
    /// Pagination is limited to the first 10,000 matching scenario results: `(page + 1) * size`
    /// must not exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter
    /// to reach later results.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchResults(request: ScenarioResultSearchRequest, requestOptions: RequestOptions? = nil) async throws -> ScenarioResultSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/scenarios/runs/results/search",
            body: request,
            requestOptions: requestOptions,
            responseType: ScenarioResultSearchResponse.self
        )
    }

    /// Get one scenario result by its ID. An app that runs scenarios gets the result it was sent,
    /// then reads its run, scenario and variant from it.
    /// 
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter resultId: The `referenceId` of the result's `scenarioResultId`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getResult(resultId: String, requestOptions: RequestOptions? = nil) async throws -> ScenarioResult {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/scenarios/runs/results/\(resultId)",
            requestOptions: requestOptions,
            responseType: ScenarioResult.self
        )
    }

    /// Report how a scenario is going or how it ended. An app that runs a scenario sets its
    /// result `RUNNING` when it starts, with the `conversationIds` it runs the scenario in. When it
    /// ends, the app sets `PASSED`, `FAILED` or `ERROR` with the `reason`. `PENDING` and
    /// `TIMED_OUT` are set only by Maven.
    /// 
    /// Only the app that owns the result's suite can report on it, and others get a 403. Maven
    /// runs the results in an `agent-designer` suite, and an older result may be in no suite, so
    /// no app can report on either.
    /// 
    /// A result that already has an outcome, such as one that timed out or whose run was
    /// cancelled, is returned unchanged, so a repeated report is harmless.
    /// 
    /// <Note>**Required permission:** `create:simulations`</Note>
    ///
    /// - Parameter resultId: The `referenceId` of the result's `scenarioResultId`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patchResult(resultId: String, request: Requests.ScenarioResultPatchRequest, requestOptions: RequestOptions? = nil) async throws -> ScenarioResult {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/scenarios/runs/results/\(resultId)",
            body: request,
            requestOptions: requestOptions,
            responseType: ScenarioResult.self
        )
    }
}