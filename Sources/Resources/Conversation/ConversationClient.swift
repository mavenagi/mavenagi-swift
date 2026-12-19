import Foundation

public final class ConversationClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Initialize a new conversation.
    /// Only required if the ask request wishes to supply conversation level data or when syncing to external systems.
    /// 
    /// Conversations can not be modified using this API. If the conversation already exists then the existing conversation will be returned.
    /// 
    /// The conversation belongs to the calling app. Whether it is a simulation is fixed here, when it is created: pass
    /// `simulationContext` to make it one.
    /// 
    /// After initialization,
    /// - metadata can be changed using the `updateConversationMetadata` API.
    /// - messages can be added to the conversation with the `appendNewMessages`, `askSync` or `ask` APIs.
    /// 
    /// <Note>**Required permission:** `ask:agent`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func initialize(request: ConversationRequest, requestOptions: RequestOptions? = nil) async throws -> InitializeConversationResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations",
            body: request,
            requestOptions: requestOptions,
            responseType: InitializeConversationResponse.self
        )
    }

    /// Update mutable conversation fields.
    /// 
    /// The `appId` field can be provided to update a conversation owned by a different app.
    /// All other fields will overwrite the existing value on the conversation only if provided.
    /// 
    /// A closed conversation (`open` set to false) cannot be reopened: a patch setting `open` to true
    /// returns a 400. Its other fields can still be patched.
    /// 
    /// <Note>**Required permission:** `ask:agent`</Note>
    ///
    /// - Parameter conversationId: The ID of the conversation to patch
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func patch(conversationId: String, request: ConversationPatchRequest, requestOptions: RequestOptions? = nil) async throws -> ConversationResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/conversations/\(conversationId)",
            body: request,
            requestOptions: requestOptions,
            responseType: ConversationResponse.self
        )
    }

    /// Get a conversation with its messages. Search results have no messages, so get each
    /// conversation you need to review before you say why the agent answered as it did.
    /// 
    /// <Note>**Required permission:** `read:conversations`</Note>
    ///
    /// - Parameter conversationId: The ID of the conversation to get
    /// - Parameter appId: The App ID of the conversation to get. If not provided the ID of the calling app will be used.
    /// - Parameter translationLanguage: The language to translate the conversation analysis into
    /// - Parameter includeLogic: Whether to return `logic` on each message. Defaults to `true`. Pass `false` to leave it out, which makes the response much smaller. On a bot message, its `knowledge` item lists the documents the agent reviewed and used, including ones without a URL that `metadata.sources` leaves out. On a user message, its `piiRedactions` lists the parts of the text that PII redaction masked and the category that matched each, so keep the default when you need to say why a message shows as masked.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(conversationId: String, appId: String? = nil, translationLanguage: String? = nil, includeLogic: Bool? = nil, requestOptions: RequestOptions? = nil) async throws -> ConversationResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/conversations/\(conversationId)",
            queryParams: [
                "appId": appId.map { .string($0) }, 
                "translationLanguage": translationLanguage.map { .string($0) }, 
                "includeLogic": includeLogic.map { .bool($0) }
            ],
            requestOptions: requestOptions,
            responseType: ConversationResponse.self
        )
    }

    /// Wipes the user content from a conversation.
    /// The conversation and its ID still exist afterwards, and so does its non-content data, so it still counts in metrics.
    /// The conversation is sealed against further writes as soon as this call returns: adding or changing messages fails with `409 Conflict`, and so does deleting it again once the wipe has finished.
    /// The call answers `202 Accepted` and the wipe finishes on its own shortly after. Until it does, getting or searching the conversation can still return its original message text.
    /// 
    /// Simulation conversations will no longer be visible in search results nor metrics.
    /// Non-simulation conversations remain visible; they cannot be fully removed from the system.
    /// 
    /// <Warning>This is a destructive operation and cannot be undone. <br/><br/>
    /// What is wiped: the conversation's `subject` and `analysis.agentResponse` are cleared, and `analysis.userRequest` is replaced with `reason`.
    /// Every message's text, from the user and the agent alike, is replaced with `reason`, and its attachments and attachment warnings, follow-up questions, backend LLM prompt and history, the data actions returned, and action arguments are cleared.
    /// Evaluation results for the conversation are deleted, the payloads recorded on its trigger and action executions are cleared, and the message recorded on each of its Conversation Kickoff executions is cleared. <br/><br/>
    /// What is kept: the conversation's metadata, each message's charts, structured answer and app-supplied metadata, the conversation's intelligent field values, its feedback and events, and the users who took part. To wipe a user's data, use `DELETE /users/{userId}` or `DELETE /agentusers/{agentUserId}`.</Warning>
    /// 
    /// <Note>**Required permission:** `delete:conversations`</Note>
    ///
    /// - Parameter conversationId: The ID of the conversation to delete
    /// - Parameter appId: The App ID of the conversation to delete. If not provided the ID of the calling app will be used.
    /// - Parameter reason: The reason for deleting the conversation. It replaces the text of every message in the conversation, and the conversation's `analysis.userRequest`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(conversationId: String, appId: String? = nil, reason: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/conversations/\(conversationId)",
            queryParams: [
                "appId": appId.map { .string($0) }, 
                "reason": .string(reason)
            ],
            requestOptions: requestOptions
        )
    }

    /// Append messages to an existing conversation. The conversation must be initialized first. If a message with the same ID already exists, it will be ignored. Messages do not allow modification.
    /// 
    /// A closed conversation (`open` set to false) takes no new messages and returns a 400.
    /// 
    /// <Note>**Required permission:** `ask:agent`</Note>
    ///
    /// - Parameter conversationId: The ID of the conversation to append messages to
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func appendNewMessages(conversationId: String, request: [ConversationMessageRequest], requestOptions: RequestOptions? = nil) async throws -> ConversationResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/\(conversationId)/messages",
            body: request,
            requestOptions: requestOptions,
            responseType: ConversationResponse.self
        )
    }

    /// Deprecated: use `askSync`, which takes the same request and returns only the agent's reply instead of the
    /// whole conversation.
    /// 
    /// Get an answer from Maven for a given user question. If the user question or its answer already exists,
    /// they will be reused and will not be updated. Messages do not allow modification once generated.
    /// 
    /// If no conversation with this ID exists for the calling app, `ask` creates one, and it is live, not a simulation:
    /// its actions run against real systems. To test without acting on real systems, call `initialize` first with a
    /// `simulationContext` whose `defaultActionBehavior` is a `fixedResponse`. The lookup uses the calling app only, so
    /// the ID of a conversation another app created starts a new conversation under the calling app rather than
    /// continuing that one.
    /// 
    /// The response leaves out each message's `logic`. Its `summary` and `analysis` are calculated on a delay, so they
    /// may not reflect this answer yet (for example `summary.matchedCharterIds` or `analysis.intelligentFieldValues`);
    /// read them later with `get`.
    /// 
    /// A closed conversation (`open` set to false) takes no new questions and returns a 400.
    /// 
    /// Concurrency Behavior:
    /// - If another API call is made for the same user question while a response is mid-stream, partial answers may be returned.
    /// - The second caller will receive a truncated or partial response depending on where the first stream is in its processing. The first caller's stream will remain unaffected and continue delivering the full response.
    /// 
    /// Known Limitation:
    /// - The API does not currently expose metadata indicating whether a response or message is incomplete. This will be addressed in a future update.
    /// 
    /// <Note>**Required permission:** `ask:agent`</Note>
    ///
    /// - Parameter conversationId: The ID of a new or existing conversation to use as context for the question
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func ask(conversationId: String, request: AskRequest, requestOptions: RequestOptions? = nil) async throws -> ConversationResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/\(conversationId)/ask",
            body: request,
            requestOptions: requestOptions,
            responseType: ConversationResponse.self
        )
    }

    /// Get an answer from Maven for a given user question, and return only the agent's reply to it. It takes the same
    /// request as `ask`, which returns the whole conversation. If the user question or its answer already
    /// exists, they will be reused and will not be updated.
    /// 
    /// If no conversation with this ID exists for the calling app, `askSync` creates one, and it is live, not a
    /// simulation: its actions run against real systems. To test without acting on real systems, call `initialize`
    /// first with a `simulationContext` whose `defaultActionBehavior` is a `fixedResponse`. The lookup uses only the calling
    /// app. An ID from another app's conversation starts a new conversation under the calling app.
    /// 
    /// The reply has no `logic`. To read the `logic`, the `summary` or the `analysis`, call `get`.
    /// 
    /// A closed conversation (`open` set to false) takes no new questions and returns a 400. A conversation with
    /// `llmEnabled` set to false records the question and returns a 400, since the agent writes no reply.
    /// 
    /// Concurrency Behavior:
    /// - If another API call is made for the same user question while a response is mid-stream, partial answers may be returned.
    /// - The second caller will receive a truncated or partial response depending on where the first stream is in its processing. The first caller's stream will remain unaffected and continue delivering the full response.
    /// 
    /// Known Limitation:
    /// - The API does not currently expose metadata indicating whether a response or message is incomplete. This will be addressed in a future update.
    /// 
    /// <Note>**Required permission:** `ask:agent`</Note>
    ///
    /// - Parameter conversationId: The ID of a new or existing conversation to use as context for the question
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func askSync(conversationId: String, request: AskRequest, requestOptions: RequestOptions? = nil) async throws -> BotMessage {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/\(conversationId)/ask_sync",
            body: request,
            requestOptions: requestOptions,
            responseType: BotMessage.self
        )
    }

    /// Get an answer from Maven for a given user question with a streaming response. The response will be sent as a stream of events.
    /// The text portions of stream responses should be concatenated to form the full response text.
    /// Action and metadata events should overwrite past data and do not need concatenation.
    /// 
    /// If no conversation with this ID exists for the calling app, `askStream` creates one, and it is live, not a
    /// simulation: its actions run against real systems. To test without acting on real systems, call `initialize`
    /// first with a `simulationContext` whose `defaultActionBehavior` is a `fixedResponse`. The lookup uses the calling
    /// app only, so the ID of a conversation another app created starts a new conversation under the calling app rather
    /// than continuing that one.
    /// 
    /// If the user question or its answer already exists, they will be reused and will not be updated.
    /// Messages do not allow modification once generated.
    /// 
    /// A closed conversation (`open` set to false) takes no new questions and returns a 400.
    /// 
    /// Concurrency Behavior:
    /// - If another API call is made for the same user question while a response is mid-stream, partial answers may be returned.
    /// - The second caller will receive a truncated or partial response depending on where the first stream is in its processing. The first caller's stream will remain unaffected and continue delivering the full response.
    /// 
    /// Known Limitation:
    /// - The API does not currently expose metadata indicating whether a response or message is incomplete. This will be addressed in a future update.
    /// 
    /// <Note>**Required permission:** `ask:agent`</Note>
    ///
    /// - Parameter conversationId: The ID of a new or existing conversation to use as context for the question
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func askStream(conversationId: String, request: AskRequest, requestOptions: RequestOptions? = nil) async throws -> JSONValue {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/\(conversationId)/ask_stream",
            body: request,
            requestOptions: requestOptions,
            responseType: JSONValue.self
        )
    }

    /// <Warning>**In development.** Voice calls are an early release. The protocols, limits and
    /// behavior can change before general availability.</Warning>
    /// 
    /// For how calls work end to end, see [Voice Calls](/docs/api-reference/api-reference/conversation/voice).
    /// 
    /// Returns a credential that connects one voice call to a conversation. The caller speaks as `userId`, and the
    /// agent answers by voice, in the same conversation that `ask`, `askSync` and `askStream` use.
    /// 
    /// It checks what `ask` checks. If no conversation with this ID exists for the calling app, `connectVoice` creates
    /// one, as `ask` does. A closed conversation (`open` set to false) returns a 400. Voice and text conversations
    /// stay apart: a call connects only to a new conversation, a conversation with no messages, or a conversation
    /// that already had a call. Any other conversation returns a 400. A conversation with a `users`
    /// audience takes calls only from its members. With a person's own token, `userId` is the person's own ID, as in
    /// `ask`, and the call speaks as them.
    /// 
    /// Call this endpoint from your server and give `token` and `connectUrl` to the client that carries the audio.
    /// Never send your app secret to a browser.
    /// 
    /// Connect before `expiresAt`. A token connects one call only. A call that is already connected keeps going
    /// after `expiresAt`. A client that loses its connection asks your server for a new token and connects again.
    /// 
    /// Each protocol uses the token in its own way:
    /// - **WEBRTC**: `connectUrl` is a WHIP endpoint (RFC 9725). POST your SDP offer to it with
    ///   `Authorization: Bearer <token>` and `Content-Type: application/sdp`. The `201` response holds
    ///   the SDP answer. To hang up, send `DELETE` to the URL in its `Location` header. To get the
    ///   call's transcript and speech events, open a data channel with the label `events` in the offer.
    ///   It carries the server messages of the realtime conversations WebSocket, except audio and marks.
    /// - **WEBSOCKET**: `connectUrl` is a `wss://` URL. Open a WebSocket to it with the token in the
    ///   `token` query parameter, because a browser cannot set headers on a WebSocket. Then send the
    ///   messages of the realtime conversations WebSocket. The token works only once, so a URL that
    ///   a log keeps cannot connect another call.
    /// - **SIP**: `connectUrl` is a SIP URI. Send an INVITE to it with the token in the `X-Maven-Token`
    ///   header.
    /// 
    /// <Note>**Required permission:** `ask:agent`</Note>
    ///
    /// - Parameter conversationId: The ID of a new or existing conversation to connect the call to
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func connectVoice(conversationId: String, request: ConnectVoiceRequest, requestOptions: RequestOptions? = nil) async throws -> ConnectVoiceResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/\(conversationId)/voice/connect",
            body: request,
            requestOptions: requestOptions,
            responseType: ConnectVoiceResponse.self
        )
    }

    /// Deprecated. Set the agent's `categoryIntelligentFieldId` and read that intelligent field's value instead.
    /// 
    /// Uses an LLM flow to categorize the conversation.
    /// 
    /// Returns a 400 for new agents and for any agent with a `categoryIntelligentFieldId`. Their conversation categories come only from that intelligent field: read the field's value, or react to it changing with an `EVENT_CREATED` trigger on the `INTELLIGENT_FIELD_VALUE_CHANGED` system event.
    ///
    /// - Parameter conversationId: The ID of the conversation to categorize
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func categorize(conversationId: String, requestOptions: RequestOptions? = nil) async throws -> CategorizationResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/\(conversationId)/categorize",
            requestOptions: requestOptions,
            responseType: CategorizationResponse.self
        )
    }

    /// Deprecated. Use the Create events API instead, which records feedback as a user event:
    /// emit a `USER` event with an `eventName` of `BUTTON_CLICKED` for thumbs up/down or
    /// `TEXT_INSERTED` for inserts.
    /// 
    /// Update feedback or create it if it doesn't exist.
    /// 
    /// Once the conversation has been deleted, the request can be refused with `409 Conflict`.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createFeedback(request: FeedbackRequest, requestOptions: RequestOptions? = nil) async throws -> Feedback {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/feedback",
            body: request,
            requestOptions: requestOptions,
            responseType: Feedback.self
        )
    }

    /// Submit a filled out action form.
    /// Action forms can not be submitted more than once, attempting to do so will result in an error.
    /// 
    /// Additionally, form submission is only allowed when the form is the last message in the conversation.
    /// Forms should be disabled in surface UI if a conversation continues and they remain unsubmitted.
    /// 
    /// A form cannot be submitted on a closed conversation (`open` set to false): that returns a 400.
    /// 
    /// <Note>**Required permission:** `ask:agent`</Note>
    ///
    /// - Parameter conversationId: The ID of a conversation the form being submitted belongs to
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func submitActionForm(conversationId: String, request: SubmitActionFormRequest, requestOptions: RequestOptions? = nil) async throws -> ConversationResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/\(conversationId)/submit-form",
            body: request,
            requestOptions: requestOptions,
            responseType: ConversationResponse.self
        )
    }

    /// Replaced by `updateConversationMetadata`.
    /// 
    /// Adds metadata to an existing conversation. If a metadata field already exists, it will be overwritten.
    /// 
    /// When a metadata size limit is enforced for the agent, each entry may be at most 8,192 bytes by default, counting the key and value together, plus one byte, in UTF-8. A larger entry returns a 400 that names the key.
    /// 
    /// A closed conversation (`open` set to false) takes no new metadata and returns a 400.
    ///
    /// - Parameter conversationId: The ID of a conversation the metadata being added belongs to
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func addConversationMetadata(conversationId: String, request: [String: String], requestOptions: RequestOptions? = nil) async throws -> [String: String] {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/\(conversationId)/metadata",
            body: request,
            requestOptions: requestOptions,
            responseType: [String: String].self
        )
    }

    /// Update metadata supplied by the calling application for an existing conversation.
    /// Does not modify metadata saved by other apps.
    /// 
    /// The values are saved under the calling app, whichever app the conversation belongs to. For
    /// example, a custom capability's writes go under the agent's default app. Read them back from
    /// `allMetadata` of `get`, keyed by that app's ID. A Charter's conversation metadata rule reads
    /// every app's metadata merged, and the conversation's own app wins when two apps set one key.
    /// 
    /// If a metadata field already exists for the calling app, it will be overwritten.
    /// If it does not exist, it will be added. Will not remove metadata fields.
    /// 
    /// Returns all metadata saved by any app on the conversation.
    /// 
    /// A closed conversation (`open` set to false) takes no new metadata and returns a 400.
    /// 
    /// <Note>**Required permission:** `ask:agent`</Note>
    ///
    /// - Parameter conversationId: The ID of the conversation to modify metadata for
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateConversationMetadata(conversationId: String, request: UpdateMetadataRequest, requestOptions: RequestOptions? = nil) async throws -> ConversationMetadata {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/conversations/\(conversationId)/metadata",
            body: request,
            requestOptions: requestOptions,
            responseType: ConversationMetadata.self
        )
    }

    /// Search conversations. A result is a preview: it has the conversation's analysis but no
    /// messages, so it does not show what the agent said or which knowledge and actions it used.
    /// Before you say why the agent answered as it did, or suggest how to fix the agent, read each
    /// conversation you draw on with `conversation.get`.
    /// 
    /// Simulations, such as conversations from the Simulator or a scenario run, are left out unless
    /// `filter.simulationFilter` is `SIMULATIONS` or `ALL`.
    /// 
    /// To count conversations or follow a trend, use `analytics.getConversationTable` or
    /// `analytics.getConversationChart`. They return only the numbers. Search returns each
    /// conversation with its analysis and intelligent field values, so one page of 25 can be more
    /// than 50,000 characters.
    /// 
    /// Pagination is limited to the first 10,000 matching conversations: `(page + 1) * size` must
    /// not exceed 10,000, and a request beyond that is rejected with a 400. To read past the
    /// 10,000th result, use `searchCursor`.
    /// 
    /// `searchCursor` orders results by creation time and has no `sort` field. Its defaults differ
    /// from `search` in two ways:
    /// - Without `sort`, `search` returns the oldest conversations first. `searchCursor` returns the
    ///   newest first unless `sortDesc` is `false`.
    /// - Without a `filter`, `search` returns conversations of every `billable` value.
    ///   `searchCursor` leaves out `INELIGIBLE` ones unless `filter.billable` includes it; a `resolutionStatus` filter replaces that default.
    /// 
    /// <Note>**Required permission:** `read:conversations`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func search(request: ConversationsSearchRequest, requestOptions: RequestOptions? = nil) async throws -> ConversationsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/search",
            body: request,
            requestOptions: requestOptions,
            responseType: ConversationsResponse.self
        )
    }

    /// Search conversations using cursor pagination, which can read past the 10,000th result that
    /// `search` cannot reach.
    /// 
    /// Results are ordered by conversation creation time. Start with no `cursor`, then pass each
    /// response's `nextCursor` back unchanged until the response omits it. Keep every other field
    /// identical for the whole traversal — changing the filter, size, or sort direction mid-way is
    /// rejected rather than silently restarting you at the beginning.
    /// 
    /// `nextCursor` is the only reliable end-of-results signal. Do not stop early because a page
    /// came back with fewer conversations than you asked for: that happens legitimately, and more
    /// pages may still remain.
    /// 
    /// <Note>**Required permission:** `read:conversations`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchCursor(request: ConversationsCursorSearchRequest, requestOptions: RequestOptions? = nil) async throws -> ConversationsCursorSearchResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/search/cursor",
            body: request,
            requestOptions: requestOptions,
            responseType: ConversationsCursorSearchResponse.self
        )
    }

    /// Export conversations to a CSV file.
    /// 
    /// This will output a summary of each conversation that matches the supplied filter. Only the first 10,000 matching conversations can be exported: `(page + 1) * size` must not exceed 10,000, and a request beyond that is rejected with a 400.
    /// 
    /// For most use cases it is recommended to use the `search` API instead and convert the JSON response to your desired format.
    /// The CSV format may change over time and should not be relied upon by code consumers.
    /// 
    /// <Note>**Required permission:** `read:conversations`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func export(request: ConversationsSearchRequest, requestOptions: RequestOptions? = nil) async throws -> Data {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/export",
            body: request,
            requestOptions: requestOptions,
            responseType: Data.self
        )
    }

    /// Deprecated: create each simulation through the API instead. Call `initialize` with a `simulationContext`
    /// to create a simulation conversation, then call `askSync` or `askStream` with its question. To keep a set
    /// of tests and run them again after each change, use the scenarios API (`scenarios.createOrUpdate`,
    /// `scenarios.startRun`).
    /// 
    /// Import simulation conversations from a CSV file.
    /// 
    /// This CSV format is very simple and only allows for one column: `question`. A header containing this column is required.
    /// Each row will generate one simulation conversation, using the provided response config, if present.
    /// The file can have at most 1,000 non-blank rows; a larger file is rejected with a 400.
    /// 
    /// Shown in Agent Designer as "Import questions".
    /// 
    /// <Note>**Required permission:** `create:simulations`. Importing simulations also needs `ask:agent`, `read:agents` and `edit:agents`.</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func importSimulations(request: Requests.SimulationImportRequest, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/import_simulations",
            contentType: .multipartFormData,
            body: request.asMultipartFormData(),
            requestOptions: requestOptions
        )
    }

    /// Deliver a message to a user or conversation.
    /// 
    /// Send `content` with `contentType: message` to deliver a message as written, or `contentType: ask`
    /// to have the agent take a `WELCOME` or `PROACTIVE` turn and deliver its reply. Either way the app
    /// that owns the conversation receives the message through its `handleMessage` hook.
    /// 
    /// A closed conversation (`open` set to false) takes no new messages and returns a 400.
    /// 
    /// To reach a user rather than a known conversation, send `type: user`. The message goes to one of that
    /// user's open conversations, chosen as described on `appIds`. The response's `conversationId` names the
    /// conversation it went to.
    /// 
    /// <Warning>
    /// Currently, messages can only be successfully delivered to conversations with the `ASYNC` capability.
    /// Delivering to a user only reaches a conversation that already exists, unless `openConversation` is set
    /// and one of the apps in `appIds` opens a new one.
    /// </Warning>
    /// 
    /// <Warning>
    /// Retrying a delivery is not supported. Sending the same `conversationMessageId` again saves the message, or an
    /// `ask`'s reply, only once in a conversation, but calls the app's `handleMessage` hook again each time. With
    /// `type: user`, a repeat can also go to a different conversation if the user's conversations changed in between,
    /// so the message is saved and delivered twice.
    /// </Warning>
    /// 
    /// <Note>**Required permission:** `ask:agent`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deliverMessage(request: DeliverMessageRequest, requestOptions: RequestOptions? = nil) async throws -> DeliverMessageResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversations/deliver-message",
            body: request,
            requestOptions: requestOptions,
            responseType: DeliverMessageResponse.self
        )
    }
}