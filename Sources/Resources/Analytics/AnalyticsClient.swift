import Foundation

public final class AnalyticsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Retrieves structured conversation data formatted as a table, allowing users to group, filter, and define specific metrics to display as columns.
    /// 
    /// To count conversations, leave `fieldGroupings` empty and add one `count` column. The result
    /// is a single row. Like search, the filter leaves out simulations and conversations that are
    /// not eligible for billing. To count every conversation, set `conversationFilter.simulationFilter`
    /// to `ALL` and list all three `billable` values.
    /// 
    /// <Note>**Required permission:** `read:conversations`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getConversationTable(request: ConversationTableRequest, requestOptions: RequestOptions? = nil) async throws -> ConversationTableResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/tables/conversations",
            body: request,
            requestOptions: requestOptions,
            responseType: ConversationTableResponse.self
        )
    }

    /// Fetches conversation data visualized in a chart format. Supported chart types include pie chart, date histogram, and stacked bar charts.
    /// 
    /// <Note>**Required permission:** `read:conversations`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getConversationChart(request: ConversationChartRequest, requestOptions: RequestOptions? = nil) async throws -> ChartResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/charts/conversations",
            body: request,
            requestOptions: requestOptions,
            responseType: ChartResponse.self
        )
    }

    /// Export the conversation analytics table to a CSV file.
    /// 
    /// This outputs the current table view defined by the request. For most programmatic use cases, prefer `getConversationTable` and format client-side. The CSV format may change and should not be relied upon by code consumers.
    /// 
    /// <Note>**Required permission:** `read:conversations`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func exportConversationTable(request: ConversationTableRequest, requestOptions: RequestOptions? = nil) async throws -> Data {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/tables/conversations/export",
            body: request,
            requestOptions: requestOptions,
            responseType: Data.self
        )
    }

    /// Retrieves structured agent user data formatted as a table, allowing users to group, filter,  and define specific metrics to display as columns.
    /// <Note>**Required permission:** `read:agents`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getAgentUserTable(request: AgentUserTableRequest, requestOptions: RequestOptions? = nil) async throws -> AgentUserTableResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/tables/agent-users",
            body: request,
            requestOptions: requestOptions,
            responseType: AgentUserTableResponse.self
        )
    }

    /// Retrieves structured event data formatted as a table, allowing users to group, filter,  and define specific metrics to display as columns.
    /// <Note>**Required permission:** `read:events`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getEventTable(request: EventTableRequest, requestOptions: RequestOptions? = nil) async throws -> EventTableResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/tables/events",
            body: request,
            requestOptions: requestOptions,
            responseType: EventTableResponse.self
        )
    }

    /// Fetches event data visualized in a chart format. Supported chart types include pie chart, date histogram, and stacked bar charts.
    /// 
    /// <Note>**Required permission:** `read:events`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getEventChart(request: EventChartRequest, requestOptions: RequestOptions? = nil) async throws -> ChartResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/charts/events",
            body: request,
            requestOptions: requestOptions,
            responseType: ChartResponse.self
        )
    }
}