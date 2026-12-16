import Foundation

public final class MagiClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Like Ask Magi, but sends the answer as it is written, as a stream of events in the same
    /// format as Ask a question with streaming response. Concatenate the `text` events to form the
    /// answer; `metadata` and `action` events replace any earlier one.
    /// 
    /// The stream begins with a `start` event naming the answer's message ID and finishes with an
    /// `end` event. If the stream could not be relayed to the end, that `end` event carries an
    /// `error`: a `status` of 504 when Magi ran out of time, or 502 when it stopped answering. A
    /// stream that closes without an `end` event was cut off. An error before the stream begins is
    /// returned as an ordinary HTTP error response, as for Ask Magi.
    /// 
    /// The request is the same as for Ask Magi, except that it does not take an
    /// `actionFormSubmission`: submit a form through Ask Magi. Call it with an access token issued
    /// to a signed-in person, as for Ask Magi. Closing the connection stops the answer.
    /// 
    /// <Note>**Required permission:** `ask:magi`</Note>
    ///
    /// - Parameter conversationId: An ID you choose for this thread with Magi. Use a new ID to start a thread, or reuse one to ask a follow-up.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func askMagiStream(conversationId: String, request: AskMagiRequest, requestOptions: RequestOptions? = nil) async throws -> JSONValue {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/askMagi/\(conversationId)/stream",
            body: request,
            requestOptions: requestOptions,
            responseType: JSONValue.self
        )
    }
}