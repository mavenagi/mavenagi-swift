# Reference
## Actions
<details><summary><code>client.actions.<a href="/Sources/Resources/Actions/ActionsClient.swift">search</a>(request: ActionsSearchRequest, requestOptions: RequestOptions?) -> ActionsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated. Use `POST /v1/capabilities/search`, which searches every kind of capability
at once. It returns the fields every capability shares rather than the whole Action;
fetch one by its kind and reference ID for the rest.

Pagination is limited to the first 10,000 matching actions: `(page + 1) * size` must not
exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to reach
later results.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.actions.search(request: ActionsSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ActionsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.actions.<a href="/Sources/Resources/Actions/ActionsClient.swift">createOrUpdate</a>(request: ActionRequest, requestOptions: RequestOptions?) -> ActionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update an action or create it if it doesn't exist

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.actions.createOrUpdate(request: ActionRequest(
        name: "Get the user's balance",
        description: "This action calls an API to get the user's current balance.",
        userInteractionRequired: false,
        precondition: Precondition.group(
            .init(
                operator: .and,
                preconditions: [
                    Precondition.user(
                        .init(
                            key: "userKey"
                        )
                    ),
                    Precondition.user(
                        .init(
                            key: "userKey2"
                        )
                    )
                ]
            )
        ),
        userFormParameters: [],
        language: "en",
        actionId: EntityIdBase(
            referenceId: "get-balance"
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ActionRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.actions.<a href="/Sources/Resources/Actions/ActionsClient.swift">get</a>(actionReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> ActionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated. Use `GET /v1/capabilities/ACTION/{referenceId}`, which returns this same
object for an action and the equivalent for every other kind of capability.

Get an action by its supplied ID

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.actions.get(actionReferenceId: "get-balance")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**actionReferenceId:** `String` — The reference ID of the action to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the action to get. If not provided the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.actions.<a href="/Sources/Resources/Actions/ActionsClient.swift">patch</a>(actionReferenceId: String, request: Requests.ActionPatchRequest, requestOptions: RequestOptions?) -> ActionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update mutable action fields

The `appId` field can be provided to update an action owned by a different app.
All other fields will overwrite the existing value on the action only if provided.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.actions.patch(
        actionReferenceId: "get-balance",
        request: .init(
            instructions: "Use this action when the user asks about their account balance or remaining credits.",
            llmInclusionStatus: .whenRelevant,
            segmentId: .value(EntityId(
                type: .segment,
                appId: "my-billing-system",
                referenceId: "premium-users",
                organizationId: "acme",
                agentId: "support"
            ))
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**actionReferenceId:** `String` — The reference ID of the action to patch.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.ActionPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.actions.<a href="/Sources/Resources/Actions/ActionsClient.swift">delete</a>(actionReferenceId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated. Use `DELETE /v1/capabilities/ACTION/{referenceId}`, which deletes any kind of
capability the same way.

Delete an action

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.actions.delete(actionReferenceId: "get-balance")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**actionReferenceId:** `String` — The reference ID of the action to unregister. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## AgentVariants
<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">createOrUpdate</a>(request: AgentVariantRequest, requestOptions: RequestOptions?) -> AgentVariantResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new agent variant, optionally based on an existing variant, or updates it if it already exists.

Fork one working variant for each change. Before you fork, search for a variant with no traffic that already holds the change, and stage edits there.

If a baseVariantId is provided, the new variant is forked from the specified base variant: it shares the base's configuration and starts with an empty working set. A variant's base is fixed when it is created: an update must pass the same baseVariantId (or omit it, if the variant has no base), and is otherwise rejected.

Updating an existing agent variant sets its title and description, clearing the description if the request omits it, and leaves its status unchanged. Updating a deleted one resurrects it in place as an ACTIVE variant, keeping its original ID, creation metadata, and configuration. Creating or resurrecting a variant needs an ACTIVE base (reason `VARIANT_NOT_ACTIVE` otherwise), so resurrect a deleted base variant before its children. Updating an existing variant doesn't, so a retried create still succeeds after its base is archived.

Creating or resurrecting a variant is rejected with reason `VARIANT_LIMIT_REACHED` while the agent is at its limit of ACTIVE variants (25 by default; the error message gives the agent's limit). Archived and deleted variants don't count, so archive one to make room. Updating an existing ACTIVE variant isn't limited.

The response includes the details of the created or updated agent variant.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.createOrUpdate(request: AgentVariantRequest(
        baseVariantId: EntityIdWithoutAgent(
            type: .agentVariant,
            appId: "zendesk",
            referenceId: "variant_456"
        ),
        variantId: EntityIdBase(
            referenceId: "variant_789"
        ),
        title: "Support agent Working 2",
        description: ""
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `AgentVariantRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">list</a>(request: AgentVariantListRequest, requestOptions: RequestOptions?) -> ListAgentVariantsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List all agent variants for an agent

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.list(request: AgentVariantListRequest(
        page: 0,
        size: 20,
        sortDesc: true
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `AgentVariantListRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">search</a>(request: AgentVariantsSearchRequest, requestOptions: RequestOptions?) -> AgentVariantsSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search an agent's variants, most recently updated first by default. A variant must match every filter given; omitting `filter` returns every ACTIVE variant.

Each result carries the variant's traffic in the agent's latest traffic configuration revision and the number of edits staged in its working set.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.search(request: AgentVariantsSearchRequest(
        filter: AgentVariantFilter(
            live: true
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `AgentVariantsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">get</a>(variantReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> AgentVariantResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieve the details of a specific agent variant by its ID

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.get(variantReferenceId: "variantReferenceId_123")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**variantReferenceId:** `String` — The referenceId of the agent variant to retrieve.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the agent variant to get. If not provided the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">patch</a>(variantReferenceId: String, request: Requests.PatchAgentVariantRequest, requestOptions: RequestOptions?) -> AgentVariantResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a specific agent variant's metadata, such as description or status. The request body can include any of the updatable fields.

A deleted variant can't be patched (reason `VARIANT_NOT_ACTIVE`). Bring it back with createOrUpdate instead, which resurrects it (its base, if it has one, must be ACTIVE).

Setting an archived variant's status back to ACTIVE is rejected with reason `VARIANT_LIMIT_REACHED` while the agent is at its limit of ACTIVE variants.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.patch(
        variantReferenceId: "variantReferenceId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**variantReferenceId:** `String` — The referenceId of the agent variant to patch.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchAgentVariantRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">updateTrafficConfig</a>(request: UpdateTrafficConfigRequest, requestOptions: RequestOptions?) -> TrafficConfigResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Adds a new traffic configuration revision for the agent in the request context. Traffic
configuration is agent-wide: each rule names the variant it routes to, and the rules
together define how the agent's live traffic is split across its variants.

Revisions are never overwritten in place: each call inserts a new revision as the successor to the agent's current one. `expectedRevisionSequence` is required once a revision already exists and acts as a compare-and-swap guard -- it must match the agent's current revision sequence or the call is rejected, ensuring only one caller's update is accepted as the successor to the revision it actually observed.

Every rule's variant must be ACTIVE and have no staged edits in its working set (`VARIANT_HAS_STAGED_EDITS`), even at 0%. The rules must route all of the agent's traffic: their percentages sum to 100, so an empty list is rejected. A revision holds only the split; there is no production or default variant, and a read or write that names no variant is rejected while its entity type is versioned (`VARIANT_REQUIRED`).

Traffic can be changed only while at least one entity type is versioned for the agent (see the agent's `migrations.versionedEntityTypes`). Otherwise the call is rejected with 501.

Shown in Agent Designer as "Traffic Control".

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.updateTrafficConfig(request: UpdateTrafficConfigRequest(
        rules: [
            TrafficRule(
                variantId: EntityId(
                    type: .agent,
                    appId: "appId",
                    referenceId: "x",
                    organizationId: "organizationId",
                    agentId: "agentId"
                ),
                percentage: 1.1,
                condition: "condition"
            ),
            TrafficRule(
                variantId: EntityId(
                    type: .agent,
                    appId: "appId",
                    referenceId: "x",
                    organizationId: "organizationId",
                    agentId: "agentId"
                ),
                percentage: 1.1,
                condition: "condition"
            )
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `UpdateTrafficConfigRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">getTrafficConfig</a>(trafficConfigReferenceId: String, trafficConfigAppId: String?, requestOptions: RequestOptions?) -> TrafficConfigResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a specific traffic configuration revision of the agent in the request context.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.getTrafficConfig(trafficConfigReferenceId: "trafficConfigReferenceId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**trafficConfigReferenceId:** `String` — The unique identifier of the traffic configuration to retrieve.
    
</dd>
</dl>

<dl>
<dd>

**trafficConfigAppId:** `String?` — The App ID of the traffic configuration to retrieve. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">getActiveTrafficConfig</a>(requestOptions: RequestOptions?) -> TrafficConfigResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the traffic configuration currently routing live traffic for the agent in the request context.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.getActiveTrafficConfig()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">listTrafficConfigs</a>(page: Int?, size: Int?, sortDesc: Bool?, requestOptions: RequestOptions?) -> ListTrafficConfigsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List the traffic configuration revisions of the agent in the request context, newest first by default.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.listTrafficConfigs()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` — Page number to return, defaults to 0
    
</dd>
</dl>

<dl>
<dd>

**size:** `Int?` — The size of the page to return, defaults to 20. Max 1000.
    
</dd>
</dl>

<dl>
<dd>

**sortDesc:** `Bool?` — Whether to sort descending (newest revision first), defaults to true
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">listEdits</a>(variantReferenceId: String, request: WorkingSetEditsRequest, requestOptions: RequestOptions?) -> WorkingSetEditsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List all working set edits associated with a specific agent variant. Intelligent field and charter edits are paged in `data`; the versioned agent settings staged are in `agentSettingEdits`, outside the page.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.listEdits(
        variantReferenceId: "variantReferenceId",
        request: WorkingSetEditsRequest(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**variantReferenceId:** `String` — The referenceId of the agent variant to retrieve.
    
</dd>
</dl>

<dl>
<dd>

**request:** `WorkingSetEditsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">getEntityEdit</a>(variantReferenceId: String, request: Requests.GetEntityEditByIdRequest, requestOptions: RequestOptions?) -> EntityEditResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the edit staged for one entity in an agent variant's working set. A 404 means nothing is staged for it. `entityId.type` must be `INTELLIGENT_FIELD` or `CHARTER`; any other type is rejected with a 400. A versioned agent setting's staged edit is read with `getSettingEdit`.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.getEntityEdit(
        variantReferenceId: "variantReferenceId",
        request: .init(entityId: EntityIdWithoutAgent(
            type: .agent,
            appId: "appId",
            referenceId: "x"
        ))
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**variantReferenceId:** `String` — The referenceId of the agent variant.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.GetEntityEditByIdRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">getSettingEdit</a>(variantReferenceId: String, request: Requests.GetSettingEditRequest, requestOptions: RequestOptions?) -> AgentSettingEdits</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the edit staged for one versioned agent setting in an agent variant's working set, the `getEntityEdit` counterpart for settings. A 404 means nothing is staged for it.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.getSettingEdit(
        variantReferenceId: "variantReferenceId",
        request: .init(setting: .systemFallbackMessage)
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**variantReferenceId:** `String` — The referenceId of the agent variant.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.GetSettingEditRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">diffWorkingSet</a>(variantReferenceId: String, request: Requests.WorkingSetDiffRequest, requestOptions: RequestOptions?) -> WorkingSetDiffResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Shows what committing an agent variant's working set would change. For each intelligent field that would change, returns one `IntelligentFieldDiff`, and for each charter one `CharterDiff`: `before` is it as the variant's snapshot has it, and `after` is it once the staged edits are applied. Each list is ordered as `compare` orders it. `agentSettings` holds the versioned agent settings the same way, and is absent when the working set changes none.

A field or charter the working set deletes is `deleted`. One created and deleted within the same working set doesn't appear.

To read one entity's staged edit, use `getEntityEdit`, or `getSettingEdit` for a versioned agent setting.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.diffWorkingSet(
        variantReferenceId: "variantReferenceId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**variantReferenceId:** `String` — The referenceId of the agent variant whose working set to diff.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.WorkingSetDiffRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">discardEdits</a>(variantReferenceId: String, appId: String?, expectedWorkingSetRevision: Int64?, requestOptions: RequestOptions?) -> AgentVariantResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Discards every edit staged in an agent variant's working set, returning the variant to its
committed configuration. Unrecoverable: the discarded edits are gone.

Succeeds with the variant unchanged when the working set is already empty. Published
versions of the affected entities are untouched -- only the staged edits are removed.

Pass `expectedWorkingSetRevision` to discard only what you last read: if an edit was staged
since, the request fails with reason `STALE_WORKING_SET` and nothing is discarded. An
empty working set succeeds whatever revision is passed, so resending a discard is safe.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.discardEdits(variantReferenceId: "variantReferenceId_123")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**variantReferenceId:** `String` — The referenceId of the agent variant whose working set should be discarded.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the agent variant to discard edits for. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**expectedWorkingSetRevision:** `Int64?` — The variant's `workingSetRevision` as last read. If given and the working set has changed since, the request is rejected with reason `STALE_WORKING_SET`.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">delete</a>(variantReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> AgentVariantResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete an agent variant, and every variant forked from it. A deleted variant is marked DELETED, not erased: `createOrUpdate` with the same ID resurrects it with its configuration. Rejected while the variant has live traffic (reason `CANNOT_ARCHIVE_LIVE_VARIANT`) or while any variant forked from it is ACTIVE.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.delete(variantReferenceId: "variantReferenceId_123")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**variantReferenceId:** `String` — The referenceId of the agent variant to delete.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the agent variant field to delete. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">commit</a>(variantReferenceId: String, appId: String?, request: Requests.AgentVariantCommitRequest, requestOptions: RequestOptions?) -> AgentVariantResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Commits the source variant's staged edits: creates a new agent variant, named by `newVariantId`, whose configuration is the source's plus the edits staged in its working set. The source keeps its own configuration. The response describes the new variant.

The new variant's base is the source's base, even if that base has since been archived, so it takes the source's place next to the same variants. Its `committedFromVariantId` names the source. It's created in the calling app. By default the source's working set is cleared; pass `clearWorkingSet: false` to keep it.

Pass `archiveSource: true` to replace the source: the source is archived in the same transaction that creates the new variant, so either both happen or neither does. The source then no longer counts toward the agent's limit of ACTIVE variants, so a replace succeeds at the limit.

To test staged edits, commit with `archiveSource: true` and test the new variant. It has no traffic, so you can stage fixes on it and commit again. Each round then replaces the variant instead of adding one.

Mint a new `newVariantId` for each commit. A request naming a variant that already exists, deleted ones included, is rejected, so a resend after a lost response fails with `VARIANT_ALREADY_EXISTS`: read the variant by `newVariantId` to see what the first attempt committed.

Rejections:
- `VARIANT_NOT_ACTIVE`: the source is archived or deleted.
- `STALE_WORKING_SET`: `expectedWorkingSetRevision` isn't the source's current `workingSetRevision`. Re-read the working set and retry.
- `WORKING_SET_HAS_UNVERSIONED_EDITS`: the working set holds edits of an entity type or agent setting that isn't versioned for the agent now. This can only happen after Maven turns versioning off for the agent; contact Maven support.
- `NOTHING_TO_COMMIT`: the staged edits don't change the source's configuration.
- `VARIANT_ALREADY_EXISTS`: a variant named `newVariantId` already exists.
- `CANNOT_ARCHIVE_LIVE_VARIANT`: `archiveSource` is true and the source has live traffic, so it can't be archived. Move its traffic elsewhere, or commit without `archiveSource`.
- `VARIANT_LIMIT_REACHED`: the agent is at its limit of ACTIVE variants (25 by default; the error message gives the agent's limit), and the new variant would exceed it. A commit with `archiveSource: true` doesn't add one, so it isn't refused at the limit. Otherwise, archive or delete a variant, then retry.

`archiveSource: true` can't be combined with `clearWorkingSet: false` (a 400 with no reason), since the kept edits would be left on an archived variant.

Shown in Agent Designer as "Publish".

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.commit(
        variantReferenceId: "variantReferenceId",
        request: .init(
            newVariantId: EntityIdBase(
                referenceId: "x"
            ),
            expectedWorkingSetRevision: 1000000,
            title: "title"
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**variantReferenceId:** `String` — The referenceId of the agent variant whose staged edits to commit.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the agent variant to commit. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.AgentVariantCommitRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agentVariants.<a href="/Sources/Resources/AgentVariants/AgentVariantsClient.swift">compare</a>(request: AgentVariantCompareRequest, requestOptions: RequestOptions?) -> AgentVariantCompareResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Compares the intelligent fields, charters and versioned agent settings in two variants' snapshots: what changed going from `fromVariantId`, the baseline, to `toVariantId`, as `git diff <from> <to>` reads. So comparing from a variant's `baseVariantId` to the variant shows what the variant changed. Staged edits aren't included; diff those with `diffWorkingSet`.

Each field that differs is one `IntelligentFieldDiff`, and each charter one `CharterDiff`, oldest change first: `before` is it as `fromVariantId` has it and `after` as `toVariantId` has it. `agentSettings` holds every versioned agent setting on each side when any differs, and is absent when none does. A field or charter at a DELETED version counts as absent, so one deleted in `toVariantId` is `deleted`.

`entityId` narrows the differences to one intelligent field or charter, and `setting` to one versioned agent setting; naming both is rejected with a 400.

Either variant can be archived or deleted. Comparing a variant with itself returns no differences.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agentVariants.compare(request: AgentVariantCompareRequest(
        fromVariantId: EntityIdWithoutAgent(
            type: .agentVariant,
            appId: "zendesk",
            referenceId: "variant_123"
        ),
        toVariantId: EntityIdWithoutAgent(
            type: .agentVariant,
            appId: "zendesk",
            referenceId: "variant_456"
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `AgentVariantCompareRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Agents
<details><summary><code>client.agents.<a href="/Sources/Resources/Agents/AgentsClient.swift">search</a>(request: AgentsSearchRequest, requestOptions: RequestOptions?) -> AgentsSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search for agents across all organizations.

Only Maven staff hold this permission.

<Note>**Required permission:** `read:all-organizations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agents.search(request: AgentsSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `AgentsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agents.<a href="/Sources/Resources/Agents/AgentsClient.swift">list</a>(organizationReferenceId: String, requestOptions: RequestOptions?) -> [Agent]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists all agents for an organization

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agents.list(organizationReferenceId: "organizationReferenceId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationReferenceId:** `String` — The ID of the organization.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agents.<a href="/Sources/Resources/Agents/AgentsClient.swift">create</a>(organizationReferenceId: String, agentReferenceId: String, request: CreateAgentRequest, requestOptions: RequestOptions?) -> Agent</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a new agent

<Note>**Required permission:** `create:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agents.create(
        organizationReferenceId: "organizationReferenceId",
        agentReferenceId: "agentReferenceId",
        request: CreateAgentRequest(
            name: "name",
            environment: .demo
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationReferenceId:** `String` — The ID of the organization.
    
</dd>
</dl>

<dl>
<dd>

**agentReferenceId:** `String` — The ID of the agent.
    
</dd>
</dl>

<dl>
<dd>

**request:** `CreateAgentRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agents.<a href="/Sources/Resources/Agents/AgentsClient.swift">get</a>(organizationReferenceId: String, agentReferenceId: String, requestOptions: RequestOptions?) -> Agent</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an agent

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agents.get(
        organizationReferenceId: "organizationReferenceId",
        agentReferenceId: "agentReferenceId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationReferenceId:** `String` — The ID of the organization.
    
</dd>
</dl>

<dl>
<dd>

**agentReferenceId:** `String` — The ID of the agent.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agents.<a href="/Sources/Resources/Agents/AgentsClient.swift">patch</a>(organizationReferenceId: String, agentReferenceId: String, request: Requests.AgentPatchRequest, requestOptions: RequestOptions?) -> Agent</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update mutable agent fields 
All fields will overwrite the existing value on the agent only if provided.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agents.patch(
        organizationReferenceId: "organizationReferenceId",
        agentReferenceId: "agentReferenceId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationReferenceId:** `String` — The ID of the organization.
    
</dd>
</dl>

<dl>
<dd>

**agentReferenceId:** `String` — The ID of the agent.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.AgentPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agents.<a href="/Sources/Resources/Agents/AgentsClient.swift">delete</a>(organizationReferenceId: String, agentReferenceId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete an agent.

<Note>**Required permission:** `delete:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agents.delete(
        organizationReferenceId: "organizationReferenceId",
        agentReferenceId: "agentReferenceId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationReferenceId:** `String` — The ID of the organization.
    
</dd>
</dl>

<dl>
<dd>

**agentReferenceId:** `String` — The ID of the agent.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agents.<a href="/Sources/Resources/Agents/AgentsClient.swift">getVersionedSettings</a>(organizationReferenceId: String, agentReferenceId: String, variantReferenceId: String?, variantAppId: String?, requestOptions: RequestOptions?) -> VersionedAgentSettings</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the agent's system fallback message and content-safety reply instructions.

Maven can turn on versioning for either setting. A versioned setting is listed in the
agent's `migrations.versionedEntityTypes`, and its changes go through agent variants
instead of applying to the agent directly.

- If either setting is versioned, name a variant. Each versioned setting comes back as
  that variant has it: its staged edit if there is one, otherwise what was last
  published; a setting that isn't versioned comes back as the agent has it. Without a
  variant, the request is rejected with reason `VARIANT_REQUIRED`.
- If neither setting is versioned, don't name a variant. Both come back as the agent has
  them. Naming a variant is a 400.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agents.getVersionedSettings(
        organizationReferenceId: "organizationReferenceId",
        agentReferenceId: "agentReferenceId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationReferenceId:** `String` — The ID of the organization.
    
</dd>
</dl>

<dl>
<dd>

**agentReferenceId:** `String` — The ID of the agent.
    
</dd>
</dl>

<dl>
<dd>

**variantReferenceId:** `String?` — The agent variant to read the settings through, by reference ID.
    
</dd>
</dl>

<dl>
<dd>

**variantAppId:** `String?` — The App ID of the agent variant reference. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agents.<a href="/Sources/Resources/Agents/AgentsClient.swift">patchVersionedSettings</a>(organizationReferenceId: String, agentReferenceId: String, request: Requests.VersionedAgentSettingsPatchRequest, requestOptions: RequestOptions?) -> VersionedAgentSettings</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update the agent's system fallback message and content-safety reply instructions. Only the
fields you send change; send null to clear one.

- A versioned setting (listed in `migrations.versionedEntityTypes`) is staged in the
  variant you name, and goes live when that variant is published.
- A setting that isn't versioned is updated on the agent right away.

Name a variant if any setting you send is versioned (or, when you send none, if either
is versioned), and don't name one otherwise, as for `getVersionedSettings`.

Returns what `getVersionedSettings` returns for the same variant. Without a variant,
versioned settings are left out of the response.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.agents.patchVersionedSettings(
        organizationReferenceId: "organizationReferenceId",
        agentReferenceId: "agentReferenceId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationReferenceId:** `String` — The ID of the organization.
    
</dd>
</dl>

<dl>
<dd>

**agentReferenceId:** `String` — The ID of the agent.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.VersionedAgentSettingsPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Analytics
<details><summary><code>client.analytics.<a href="/Sources/Resources/Analytics/AnalyticsClient.swift">getConversationTable</a>(request: ConversationTableRequest, requestOptions: RequestOptions?) -> ConversationTableResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves structured conversation data formatted as a table, allowing users to group, filter, and define specific metrics to display as columns.

To count conversations, leave `fieldGroupings` empty and add one `count` column. The result
is a single row. Like search, the filter leaves out simulations and conversations that are
not eligible for billing. To count every conversation, set `conversationFilter.simulationFilter`
to `ALL` and list all three `billable` values.

<Note>**Required permission:** `read:conversations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.analytics.getConversationTable(request: ConversationTableRequest(
        conversationFilter: ConversationFilter(
            languages: [
                "en",
                "es"
            ]
        ),
        timeGrouping: .day,
        fieldGroupings: [
            ConversationGroupBy(
                field: .category
            )
        ],
        columnDefinitions: [
            ConversationColumnDefinition(
                header: "count",
                metric: ConversationMetric.count(
                    .init(

                    )
                )
            ),
            ConversationColumnDefinition(
                header: "avg_first_response_time",
                metric: ConversationMetric.average(
                    .init(
                        targetField: .firstResponseTime
                    )
                )
            ),
            ConversationColumnDefinition(
                header: "percentile_handle_time",
                metric: ConversationMetric.percentile(
                    .init(
                        targetField: .handleTime,
                        percentile: 25
                    )
                )
            )
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ConversationTableRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.analytics.<a href="/Sources/Resources/Analytics/AnalyticsClient.swift">getConversationChart</a>(request: ConversationChartRequest, requestOptions: RequestOptions?) -> ChartResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Fetches conversation data visualized in a chart format. Supported chart types include pie chart, date histogram, and stacked bar charts.

<Note>**Required permission:** `read:conversations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.analytics.getConversationChart(request: ConversationChartRequest.pieChart(
        .init(
            conversationFilter: ConversationFilter(
                languages: [
                    "en",
                    "es"
                ]
            ),
            groupBy: ConversationGroupBy(
                field: .category
            ),
            metric: ConversationMetric.count(
                .init(

                )
            )
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ConversationChartRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.analytics.<a href="/Sources/Resources/Analytics/AnalyticsClient.swift">exportConversationTable</a>(request: ConversationTableRequest, requestOptions: RequestOptions?) -> Data</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Export the conversation analytics table to a CSV file.

This outputs the current table view defined by the request. For most programmatic use cases, prefer `getConversationTable` and format client-side. The CSV format may change and should not be relied upon by code consumers.

<Note>**Required permission:** `read:conversations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.analytics.exportConversationTable(request: ConversationTableRequest(
        fieldGroupings: [
            ConversationGroupBy(
                field: .category
            ),
            ConversationGroupBy(
                field: .category
            )
        ],
        columnDefinitions: [
            ConversationColumnDefinition(
                header: "header",
                metric: ConversationMetric.count(
                    .init(

                    )
                )
            ),
            ConversationColumnDefinition(
                header: "header",
                metric: ConversationMetric.count(
                    .init(

                    )
                )
            )
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ConversationTableRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.analytics.<a href="/Sources/Resources/Analytics/AnalyticsClient.swift">getAgentUserTable</a>(request: AgentUserTableRequest, requestOptions: RequestOptions?) -> AgentUserTableResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves structured agent user data formatted as a table, allowing users to group, filter,  and define specific metrics to display as columns.
<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.analytics.getAgentUserTable(request: AgentUserTableRequest(
        agentUserFilter: AgentUserFilter(
            search: "john"
        ),
        columnDefinitions: [
            AgentUserColumnDefinition(
                header: "user_count",
                metric: AgentUserMetric.count(
                    .init(

                    )
                )
            )
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `AgentUserTableRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.analytics.<a href="/Sources/Resources/Analytics/AnalyticsClient.swift">getEventTable</a>(request: EventTableRequest, requestOptions: RequestOptions?) -> EventTableResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves structured event data formatted as a table, allowing users to group, filter,  and define specific metrics to display as columns.
<Note>**Required permission:** `read:events`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.analytics.getEventTable(request: EventTableRequest(
        eventFilter: EventFilter(
            eventTypes: [
                .user
            ]
        ),
        fieldGroupings: [
            EventGroupBy(
                field: .eventName
            )
        ],
        columnDefinitions: [
            EventColumnDefinition(
                header: "event_count",
                metric: EventMetric.count(
                    .init(

                    )
                )
            )
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `EventTableRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.analytics.<a href="/Sources/Resources/Analytics/AnalyticsClient.swift">getEventChart</a>(request: EventChartRequest, requestOptions: RequestOptions?) -> ChartResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Fetches event data visualized in a chart format. Supported chart types include pie chart, date histogram, and stacked bar charts.

<Note>**Required permission:** `read:events`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.analytics.getEventChart(request: EventChartRequest.pieChart(
        .init(
            eventFilter: EventFilter(
                eventTypes: [
                    .user
                ]
            ),
            groupBy: EventGroupBy(
                field: .eventName
            ),
            metric: EventMetric.count(
                .init(

                )
            )
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `EventChartRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## AppDirectory
<details><summary><code>client.appDirectory.<a href="/Sources/Resources/AppDirectory/AppDirectoryClient.swift">search</a>(request: DirectoryAppsSearchRequest, requestOptions: RequestOptions?) -> AppsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists apps available to install on the agent, with filtering and pagination. Each result is a
summary: `get` returns the app's full description, settings schema and instructions.

<Note>**Required permission:** `read:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.appDirectory.search(request: DirectoryAppsSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `DirectoryAppsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.appDirectory.<a href="/Sources/Resources/AppDirectory/AppDirectoryClient.swift">searchFunctions</a>(request: DirectoryFunctionsSearchRequest, requestOptions: RequestOptions?) -> DirectoryFunctionsSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Searches the Functions of the apps that `search` shows to the agent. Use it to find a
Function to bind an action to.

Each result is a Function that has a published version, in an ACTIVE state, in an app that
is not archived. Drafts, deleted Functions and INACTIVE Functions are not returned. Results
are newest first by default.

Only a Function whose `functionType` is `ACTION` can run an action. To return only those,
set `filter.functionTypes` to `[ACTION]`.

To bind an action to a result, the Function's app must be installed on the agent. If
`installed` is `NOT_INSTALLED`, install the app with `install` first. Then create an action
with `functionBinding.functionId` set to the result's `functionId` and
`functionBinding.versionId` set to its `publishedVersionId`. The action's parameters must
match the version's: read them, and the code, with `getFunction`.

<Note>**Required permission:** `read:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.appDirectory.searchFunctions(request: DirectoryFunctionsSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `DirectoryFunctionsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.appDirectory.<a href="/Sources/Resources/AppDirectory/AppDirectoryClient.swift">getFunction</a>(appId: String, functionReferenceId: String, requestOptions: RequestOptions?) -> DirectoryFunction</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a Function of an app that `search` shows to the agent, with its published version, that
version's parameters and code included. Returns 404 for a Function that `searchFunctions`
does not return. Older versions and drafts are not returned.

<Note>**Required permission:** `read:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.appDirectory.getFunction(
        appId: "appId",
        functionReferenceId: "functionReferenceId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**appId:** `String` — The app that owns the Function (`functionId.appId`).
    
</dd>
</dl>

<dl>
<dd>

**functionReferenceId:** `String` — The Function's reference ID (`functionId.referenceId`).
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.appDirectory.<a href="/Sources/Resources/AppDirectory/AppDirectoryClient.swift">get</a>(appId: String, requestOptions: RequestOptions?) -> MarketplaceAppDetail</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets an app and its installation status for the agent.

Before installing, read `installationInstructions` for what to gather and set up first, and
`settingsSchema` for the settings `install` takes.

`settings` returns each `HIDDEN` or `PARTIALLY_VISIBLE` entry as a secret reference
(`<kid>:<nonce>:<mac>`), not the secret. The reference is new on every read, so a value that
differs between two reads does not mean that the secret changed or leaked.

Installing is often not the last step. Once the app is installed:

1. Follow `instructions`, the app's post-install steps, filled in for this agent. They can
   name changes to make in the other system, such as a webhook to add.
2. Each `settingsSchema` entry of type `oauth`, including one nested in a `section`, needs a
   person to sign in to the other system, which the API cannot do. Ask someone with access to
   it to open the agent in Agent Designer, go to **Apps**, open this app and click
   **Connect**. Its value sits at the same path in `settings` as the entry in the schema:
   `settings.<key>`, or `settings.<section key>.<key>` inside a section. It is connected once
   that value has an `accessToken` (returned redacted). `status.ok: false` means the
   connection failed and needs **Reconnect**; a missing value means it was never connected.
   Connecting re-runs the app's postInstall hook.
3. An app that imports knowledge creates knowledge bases under its own `appId`, often only
   once its connection works. Find them with `knowledge.searchKnowledgeBases`, request body
   `{"filter": {"appIds": [appId]}}`. Check each import with
   `knowledge.listKnowledgeBaseVersions`: pass the returned `knowledgeBaseId.referenceId` as
   `knowledgeBaseReferenceId` and the same `appId`. `IN_PROGRESS` is still running,
   `SUCCEEDED` is done, `FAILED` needs a look, and `CANCELED` was stopped by a cancel request.
   Both calls need `read:agents`, which a caller holding only app permissions lacks.

<Note>**Required permission:** `read:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.appDirectory.get(appId: "appId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**appId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.appDirectory.<a href="/Sources/Resources/AppDirectory/AppDirectoryClient.swift">install</a>(appId: String, request: InstallDirectoryAppRequest, requestOptions: RequestOptions?) -> MarketplaceAppDetail</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Installs the app on the agent, or updates settings for an existing installation. Runs the
app's preInstall hook first: the app may store different settings than the ones sent, or
reject them with a 400. When the app names the rejected settings, the 400's `reason` is
`INVALID_SETTINGS` and its `fieldErrors` name each one; otherwise it has no `reason`. If the app returned settings and the stored settings changed while
the hook ran, answers 409; reload them and retry. Re-runs the postInstall lifecycle hook on
each call. Returns the app as `get` does once the install is
done, with its settings and post-install `instructions` filled in for the agent.

The app may not work yet. Finish its setup as `get` describes: follow `instructions`, hand
each `oauth` setting to a person to connect in Agent Designer, and check any knowledge
import.

<Note>**Required permission:** `install:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.appDirectory.install(
        appId: "appId",
        request: InstallDirectoryAppRequest(
            settings: .object([
                "key": .string("value")
            ])
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**appId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `InstallDirectoryAppRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.appDirectory.<a href="/Sources/Resources/AppDirectory/AppDirectoryClient.swift">uninstall</a>(appId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Uninstalls the app from the agent, and deletes the actions and triggers it created.

<Note>**Required permission:** `install:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.appDirectory.uninstall(appId: "appId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**appId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.appDirectory.<a href="/Sources/Resources/AppDirectory/AppDirectoryClient.swift">getSettingDownloadUrl</a>(appId: String, settingsKey: String, requestOptions: RequestOptions?) -> GetDirectoryAppSettingDownloadUrlResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a url for downloading a file app setting.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.appDirectory.getSettingDownloadUrl(
        appId: "appId",
        settingsKey: "settingsKey"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**appId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**settingsKey:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.appDirectory.<a href="/Sources/Resources/AppDirectory/AppDirectoryClient.swift">getSettingUploadUrl</a>(appId: String, settingsKey: String, request: Requests.GetAppSettingUploadUrlRequest, requestOptions: RequestOptions?) -> GetDirectoryAppSettingUploadUrlResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a presigned url for uploading a file app setting before installation.
Upload the file by sending its bytes in an HTTP PUT to the returned url.
The file must be a PNG, JPEG, SVG or web font of at most 2 MB. Once uploaded, it is read back
as the key's value, including for a key that was cleared. That value, like the returned
download URL, serves the file as a download. An `<img>` element or a CSS `@font-face` rule
shows it, but a browser that opens the URL directly downloads the file and does not show it.

`settingsKey` is the setting's full path in the app's settings schema. For an image inside a
`section`, join the section's key and the image's key with a dot, such as `branding.logo`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.appDirectory.getSettingUploadUrl(
        appId: "appId",
        settingsKey: "settingsKey",
        request: .init(
            contentLength: 1,
            contentType: "contentType"
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**appId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**settingsKey:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.GetAppSettingUploadUrlRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## AppSettings
<details><summary><code>client.appSettings.<a href="/Sources/Resources/AppSettings/AppSettingsClient.swift">search</a>(index: String, requestOptions: RequestOptions?) -> SearchAppSettingsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search for app settings which have the `$index` key set to the provided value.

Searches only the installations of the calling app, the app whose credentials make the request.

You can set the `$index` key using the Update app settings API.

<Warning>This API currently requires an organization ID and agent ID for any agent which is installed on the app. This requirement will be removed in a future update.</Warning>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.appSettings.search(index: "index")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**index:** `String` — Will return all settings which have the `$index` key set to the provided value.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.appSettings.<a href="/Sources/Resources/AppSettings/AppSettingsClient.swift">get</a>(requestOptions: RequestOptions?) -> [String: JSONValue]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the settings of the calling app's installation on the agent. The calling app is the app
whose credentials make the request, so this cannot read another app's settings. Returns 404
when the calling app is not installed on the agent. To read another app's settings, use the
app directory `get` endpoint with that app's ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.appSettings.get()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.appSettings.<a href="/Sources/Resources/AppSettings/AppSettingsClient.swift">update</a>(request: [String: JSONValue], requestOptions: RequestOptions?) -> [String: JSONValue]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update the settings of the calling app's installation on the agent. The calling app is the
app whose credentials make the request, so this cannot change another app's settings. To
change another app's settings, use the app directory `install` endpoint with that app's ID.

Performs a merge of the provided settings with the existing app settings.

- If a new key is provided, it will be added to the app settings.
- If an existing key is provided, it will be updated.
- No keys will be removed.

Note that if an array value is provided it will fully replace an existing value as arrays cannot be merged.

Returns the full app settings after the merge, including keys that were not in the request. This is the same object that Get app settings returns.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.appSettings.update(request: [
        "string": .object([
            "key": .string("value")
        ])
    ])
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `[String: JSONValue]` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Apps
<details><summary><code>client.apps.<a href="/Sources/Resources/Apps/AppsClient.swift">createOrUpdate</a>(request: AppRequest, requestOptions: RequestOptions?) -> AppResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create an app your organization owns, or replace one it already owns: every field the request
leaves out is cleared. To change only some fields, use `patch`. Send `categories`,
`capabilities`, `links` and `settingsSchema` every time, as `[]` when the app has none.

App IDs are unique across Maven, so an ID another organization uses, or a deleted app used, is a
409. Requesting a permission you don't hold is a 403.

A new app is in development: only your organization can see it in the app directory, and install
it on its agents with the app directory's install (`POST /v1/directory/{appId}/install`). Its code
runs as Functions, which you add with the Functions API. This API can't make the app public or
share it with other organizations. To set the app's logo, use `getLogoUploadUrl`.

It can also replace an app with a hosted deployment, made in App Studio. The app keeps its
deployment. It can't change the permissions of an app other organizations can install, because
the change would reach them with no consent (409).

<Note>**Required permission:** `edit:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.apps.createOrUpdate(request: AppRequest(
        shortDescription: "Looks up an order's status.",
        categories: [
            .customerSupport
        ],
        capabilities: [
            .actions
        ],
        links: [],
        settingsSchema: [
            SettingsSchemaEntry.text(
                .init(
                    key: "apiKey",
                    displayName: "API key"
                )
            )
        ],
        id: "order-lookup",
        name: "Order lookup",
        requestedPermissions: [
            "read:conversations"
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `AppRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.apps.<a href="/Sources/Resources/Apps/AppsClient.swift">get</a>(appId: String, requestOptions: RequestOptions?) -> App</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an app your organization owns, as `createOrUpdate` and `patch` return it. An app your
organization doesn't own, or that doesn't exist, is a 403. A deleted app is a 403 too, so to
confirm a delete, check that `search` no longer lists the app.

<Note>**Required permission:** `read:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.apps.get(appId: "appId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**appId:** `String` — The ID of the app.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.apps.<a href="/Sources/Resources/Apps/AppsClient.swift">patch</a>(appId: String, request: AppPatchRequest, requestOptions: RequestOptions?) -> AppResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Change some fields of an app your organization owns. Fields the request leaves out keep their
values. Set a text field to null to clear it; send `[]` to empty a list.

An app your organization doesn't own, or that doesn't exist, is a 403. Requesting a permission
you don't hold is a 403. It can also change an app with a hosted deployment, made in App Studio.
The app keeps its deployment. It can't change the permissions of an app other organizations can
install, because the change would reach them with no consent (409).

<Note>**Required permission:** `edit:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.apps.patch(
        appId: "appId",
        request: AppPatchRequest(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**appId:** `String` — The ID of the app to change.
    
</dd>
</dl>

<dl>
<dd>

**request:** `AppPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.apps.<a href="/Sources/Resources/Apps/AppsClient.swift">search</a>(request: AppsSearchRequest, requestOptions: RequestOptions?) -> AppsSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search the apps your organization owns, newest first unless `sortDesc` is false, with how many
agents each is installed on. Includes each agent's own app, which holds that agent's Functions.
Each result is a summary: `get` returns the app's full description, settings schema and
instructions.

<Note>**Required permission:** `read:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.apps.search(request: AppsSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `AppsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.apps.<a href="/Sources/Resources/Apps/AppsClient.swift">delete</a>(appId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete an app your organization owns. An app your organization doesn't own, or that doesn't exist,
is a 403.

An app that is still installed on any agent can't be deleted: uninstall it everywhere first, or
the request fails with a 409. Its `installCount` says how many agents have it, and the app
directory shows whether a given agent does; uninstall it from each with the app directory's
uninstall (`DELETE /v1/directory/{appId}/install`). That includes agents in other organizations
an app is public or shared with, which only those organizations can uninstall.

<Note>**Required permission:** `edit:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.apps.delete(appId: "appId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**appId:** `String` — The ID of the app to delete.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.apps.<a href="/Sources/Resources/Apps/AppsClient.swift">getLogoUploadUrl</a>(appId: String, request: Requests.AppLogoUploadUrlRequest, requestOptions: RequestOptions?) -> AppLogoUploadUrlResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a URL to upload the logo of an app your organization owns. Upload the file with an HTTP PUT
of its bytes to `uploadUrl`, with the `Content-Type` and `Content-Length` of this request and
the header `x-ms-blob-type: BlockBlob`. Some storage needs that header, and all storage accepts
it. The file must be a PNG, JPEG or SVG of at most 2 MB. The upload replaces the app's logo
immediately: no other call is necessary. The upload URL is valid for a short time only.

`logoUrl` returns only a PNG, JPEG or SVG of at most 2 MB. If you upload a different file, the
app has no logo. `logoUrl` serves the file as a download. An `<img>` element shows it, but a
browser that opens the URL directly downloads the file and does not show it.

`get`, `createOrUpdate` and `patch` return the logo as `logoUrl`. When the app has no logo,
`logoUrl` is not set. To remove the logo, use `deleteLogo`. This endpoint and `deleteLogo` also
work on an app with a hosted deployment, made in App Studio.

An app your organization doesn't own, or that doesn't exist, is a 403. A different file type, or
a file larger than 2 MB, is a 400.

<Note>**Required permission:** `edit:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.apps.getLogoUploadUrl(
        appId: "order-lookup",
        request: .init(
            contentType: "image/png",
            contentLength: 20480
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**appId:** `String` — The ID of the app.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.AppLogoUploadUrlRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.apps.<a href="/Sources/Resources/Apps/AppsClient.swift">deleteLogo</a>(appId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Remove the logo of an app your organization owns. After this, `get` returns no `logoUrl`. An app
with no logo is not an error. An app your organization doesn't own, or that doesn't exist, is a
403.

<Note>**Required permission:** `edit:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.apps.deleteLogo(appId: "appId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**appId:** `String` — The ID of the app.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Assets
<details><summary><code>client.assets.<a href="/Sources/Resources/Assets/AssetsClient.swift">initiateUpload</a>(request: InitiateAssetUploadRequest, requestOptions: RequestOptions?) -> InitiateAssetUploadResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Initiate an upload. 
Returns a pre-signed URL for direct file upload and an asset ID for subsequent operations.

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.assets.initiateUpload(request: InitiateAssetUploadRequest(
        type: "type"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `InitiateAssetUploadRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.assets.<a href="/Sources/Resources/Assets/AssetsClient.swift">commitUpload</a>(assetReferenceId: String, request: CommitAssetUploadRequest, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Commit an upload after successful file transfer.
Updates the asset status and makes it available for use.

An asset is committed once. Committing it again with the same checksum is safe while its file
is unchanged, so a client can retry a commit; a different checksum returns a 409. Once
committed, don't write to the upload URL again, even with the same bytes: committing after
that may return a 409, and the file then has to be uploaded as a new asset.

Commit within 30 minutes after the upload URL expires. A first commit after that returns a
409, and the file has to be uploaded as a new asset.

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.assets.commitUpload(
        assetReferenceId: "assetReferenceId",
        request: CommitAssetUploadRequest(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**assetReferenceId:** `String` — The reference ID of the asset to commit (provided by the initiate call). All other entity ID fields are inferred from the API request.
    
</dd>
</dl>

<dl>
<dd>

**request:** `CommitAssetUploadRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Capabilities
<details><summary><code>client.capabilities.<a href="/Sources/Resources/Capabilities/CapabilitiesClient.swift">getCapability</a>(capabilityType: String, referenceId: String, appId: String?, variantReferenceId: String?, variantAppId: String?, requestOptions: RequestOptions?) -> CapabilityResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Fetch one of an agent's capabilities by its type and reference ID.

The response carries the same fields the capability's own API returns, so an Action read
here and an Action read from the Actions API are the same object. Intelligent Fields are the
one exception: their own API also returns the charters referencing the field, which this
endpoint leaves out.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.capabilities.getCapability(
        capabilityType: .action,
        referenceId: "referenceId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**capabilityType:** `String` — Which kind of capability to fetch.
    
</dd>
</dl>

<dl>
<dd>

**referenceId:** `String` — The capability's reference ID, unique within its type and app.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` 

The app that owns the capability. Defaults to the calling app, which is what an app
managing its own capabilities wants.
    
</dd>
</dl>

<dl>
<dd>

**variantReferenceId:** `String?` 

The agent variant to read an intelligent field through, by reference ID.
Required for an intelligent field on an agent with versioned intelligent fields; a
request that omits it there is rejected with reason `VARIANT_REQUIRED`. Otherwise,
if omitted, the agent's only variant is used, as its snapshot has it. When a variant
is named, its staged edits are included: a field with a staged edit is returned at
that edit, a field created in the variant is returned, and a field deleted in the
variant, whether the delete is staged or already in its snapshot, returns 404.
The other capability types aren't versioned and are the same in every variant,
though a named variant must still exist.
    
</dd>
</dl>

<dl>
<dd>

**variantAppId:** `String?` — The app that owns the agent variant. Defaults to the calling app.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.capabilities.<a href="/Sources/Resources/Capabilities/CapabilitiesClient.swift">patchCapability</a>(capabilityType: String, referenceId: String, appId: String?, variantReferenceId: String?, variantAppId: String?, request: Requests.PatchCapabilityByTypeRequest, requestOptions: RequestOptions?) -> CapabilityResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Change the fields every capability has, whatever kind it is: whether the agent uses it,
its name and its description. Setting `status` is the publish and unpublish operation.
Only the fields present in the request body are changed.

An intelligent field's name cannot be changed after creation, so `name` is rejected for
one. An action, trigger or conversation kickoff takes a `name` or `description` only when
it has a `functionBinding`; for one without, the request fails with a 400. The app that
registered such a capability sets its name and description, and registers them again
when it is installed or updated. Settings particular to a kind are changed through that
capability's own API.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.capabilities.patchCapability(
        capabilityType: .action,
        referenceId: "referenceId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**capabilityType:** `String` — Which kind of capability to update.
    
</dd>
</dl>

<dl>
<dd>

**referenceId:** `String` — The capability's reference ID, unique within its type and app.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The app that owns the capability. Defaults to the calling app.
    
</dd>
</dl>

<dl>
<dd>

**variantReferenceId:** `String?` 

The agent variant to stage an intelligent field's status change in, by reference ID.
Required for an intelligent field on an agent with versioned intelligent fields; a
request that omits it there is rejected with reason `VARIANT_REQUIRED`.
The other capability types aren't versioned and are the same in every variant,
though a named variant must still exist.
    
</dd>
</dl>

<dl>
<dd>

**variantAppId:** `String?` — The app that owns the agent variant. Defaults to the calling app.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchCapabilityByTypeRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.capabilities.<a href="/Sources/Resources/Capabilities/CapabilitiesClient.swift">deleteCapability</a>(capabilityType: String, referenceId: String, appId: String?, variantReferenceId: String?, variantAppId: String?, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete one of an agent's capabilities. The agent stops using it, and it stops being
addressable: a later get, patch or delete of the same capability is a 404, and it no longer
appears in search.

With `variantReferenceId`, an intelligent field's delete is staged in that variant instead,
and takes effect when the variant is committed. Until then the agent keeps using the field,
and only a later patch or delete through the same variant is a 404.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.capabilities.deleteCapability(
        capabilityType: .action,
        referenceId: "referenceId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**capabilityType:** `String` — Which kind of capability to delete.
    
</dd>
</dl>

<dl>
<dd>

**referenceId:** `String` — The capability's reference ID, unique within its type and app.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The app that owns the capability. Defaults to the calling app.
    
</dd>
</dl>

<dl>
<dd>

**variantReferenceId:** `String?` 

The agent variant to stage an intelligent field's delete in, by reference ID.
Required for an intelligent field on an agent with versioned intelligent fields; a
request that omits it there is rejected with reason `VARIANT_REQUIRED`.
The other capability types aren't versioned and are the same in every variant,
though a named variant must still exist.
    
</dd>
</dl>

<dl>
<dd>

**variantAppId:** `String?` — The app that owns the agent variant. Defaults to the calling app.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.capabilities.<a href="/Sources/Resources/Capabilities/CapabilitiesClient.swift">simulateCapability</a>(capabilityType: String, referenceId: String, appId: String?, request: CapabilitySimulationInput, requestOptions: RequestOptions?) -> CapabilitySimulationResult</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Run one of an agent's capabilities once, as a simulation, and return what it produced.

The caller supplies everything the capability reads, so it runs in isolation: no
conversation or agent user has to exist first. The capability's app is called with mode
`SIMULATION`. What the app does in that mode is up to the app, and the platform does not
stop it from acting on real systems.

A simulated run is not recorded. It returns its result here and never appears in
capability execution search.

Actions, conversation kickoffs and event triggers can be simulated today. An event trigger
is given one event the caller describes in full; the event is never stored, and its user
does not have to exist. Intelligent fields cannot be simulated.

<Note>**Required permission:** `create:simulations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.capabilities.simulateCapability(
        capabilityType: .action,
        referenceId: "referenceId",
        request: .init(body: CapabilitySimulationInput.action(
            .init(

            )
        ))
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**capabilityType:** `String` — Which kind of capability to simulate. Must match the body's `capabilityType`.
    
</dd>
</dl>

<dl>
<dd>

**referenceId:** `String` — The capability's reference ID, unique within its type and app.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The app that owns the capability. Defaults to the calling app.
    
</dd>
</dl>

<dl>
<dd>

**request:** `CapabilitySimulationInput` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.capabilities.<a href="/Sources/Resources/Capabilities/CapabilitiesClient.swift">checkForUpgrade</a>(capabilityType: String, referenceId: String, appId: String?, requestOptions: RequestOptions?) -> CapabilityUpgradeCheck</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Compare the Function version a capability is bound to with its Function's published
version, and list how the published version's parameters differ from the bound one's.

An upgrade is available when the capability is bound, its Function has not been deleted,
and the Function's published version was created after the bound one. Adopt it by patching
the capability's `functionBinding` through its own API, with an Action's
`userFormParameters` in the same request when the parameters change.

Only Actions, Triggers and Conversation Kickoffs can be bound to a Function, so any other
type is rejected with a 400.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.capabilities.checkForUpgrade(
        capabilityType: .action,
        referenceId: "referenceId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**capabilityType:** `String` — Which kind of capability to check.
    
</dd>
</dl>

<dl>
<dd>

**referenceId:** `String` — The capability's reference ID, unique within its type and app.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The app that owns the capability. Defaults to the calling app.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.capabilities.<a href="/Sources/Resources/Capabilities/CapabilitiesClient.swift">searchCapabilities</a>(request: Requests.CapabilitiesSearchRequest, requestOptions: RequestOptions?) -> CapabilitiesSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search an agent's capabilities of every kind at once, newest first by default.

Returns the fields every capability shares. Fetch one by its type and reference ID for the
settings particular to its kind.

Sorting by `NAME` or `TYPE` instead orders ascending unless `sortDesc` says otherwise;
`sortDesc` overrides the default either way.

Deleted capabilities are never returned.

Pagination is limited to the first 10,000 matching capabilities: `(page + 1) * size` must
not exceed 10,000, and a request beyond that is rejected with a 400. Add filters to reach
later results.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.capabilities.searchCapabilities(request: .init())
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CapabilitiesSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.capabilities.<a href="/Sources/Resources/Capabilities/CapabilitiesClient.swift">searchCapabilityExecutions</a>(request: Requests.CapabilityExecutionsSearchRequest, requestOptions: RequestOptions?) -> CapabilityExecutionsSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search the recorded runs of an agent's capabilities, newest first by default. An execution
is one run of one capability for one subject, with its outcome and timing: an Event
Trigger notifying its app, or a Conversation Kickoff running when a conversation started.

Pass a conversation in `subjectIds` to get the executions recorded against it. An
`EVENT_CREATED` trigger records the event as its subject, so pass the event's ID to find
those.

Results can trail a run by a few seconds. Executions are searchable for 90 days.

Pagination is limited to the first 10,000 matching executions: `(page + 1) * size` must not
exceed 10,000, and a request beyond that is rejected with a 400. Narrow `createdAfter` and
`createdBefore` to reach later results.

Each execution includes `message` only when the caller also has `read:conversations`.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.capabilities.searchCapabilityExecutions(request: .init(subjectIds: [
        EntityId(
            type: .conversation,
            appId: "zendesk",
            referenceId: "conversation-123",
            organizationId: "acme",
            agentId: "support"
        )
    ]))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CapabilityExecutionsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Charters
<details><summary><code>client.charters.<a href="/Sources/Resources/Charters/ChartersClient.swift">createOrUpdate</a>(request: CharterRequest, requestOptions: RequestOptions?) -> CharterResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a new charter or update an existing one. Charters are governing
documents that combine a precondition (when the charter applies), a manual
(what the LLM should do), and the knowledge bases and actions the charter
makes available.

The response is the saved charter. Report its ID and `status` to whoever asked for the
change: the ID names the charter in later calls, and only an active charter applies.

All charters in an agent form a tree (forest / multi-roots). When a
charter is matched on a round, all its ancestor charters will be
incorporated. Non-leaf charters are referred to as a charter group.

Charters may specify a 0-indexed custom `userRank` that indicates
preferences among its siblings. The rank is currently only meaningful
for leaf charters as we enforce mutual exclusion among the leafs and
pick only the highest ranked (lowest numerical value) leaf to include in
the round. userRank may have gaps.

A charter saved as `ACTIVE` applies to the agent's conversations from its next reply. Create a new
charter `INACTIVE` and activate it with `patch` once its manual, precondition and references are
complete. An agent has a limit on how many charters can be `ACTIVE` at once. A change into `ACTIVE`
past that limit is rejected with a 400 whose message gives the limit; charters that are already
`ACTIVE` stay editable. `childrenExclusionPolicy` is not part of this request; set it with `patch`.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.charters.createOrUpdate(request: CharterRequest(
        parentCharterId: .null,
        segmentId: .null,
        precondition: .value(Precondition.conversation(
            .init(
                conversation: 
            )
        )),
        status: .active,
        type: .standard,
        references: CharterReferences(
            knowledgeBases: []
        ),
        name: "Cancellation Flow",
        manual: "Guide the user through the cancellation process with empathy. Always confirm their intent before proceeding.",
        charterId: EntityIdBase(
            referenceId: "cancellation-flow"
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `CharterRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charters.<a href="/Sources/Resources/Charters/ChartersClient.swift">get</a>(charterReferenceId: String, appId: String?, variantReferenceId: String?, variantAppId: String?, requestOptions: RequestOptions?) -> CharterResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a charter by its reference ID.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.charters.get(charterReferenceId: "cancellation-flow")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charterReferenceId:** `String` — The reference ID of the charter to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the charter to get. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**variantReferenceId:** `String?` 

The agent variant reference ID to read the charter through. Its staged edits are
included: a charter with a staged edit is read at that edit, a charter created in the
variant is included, and a charter deleted in the variant, whether the delete is
staged or already in its snapshot, is a 404, as is one the variant doesn't carry. If
not provided, the request is rejected with `VARIANT_REQUIRED` while charters are
versioned for the agent, and otherwise reads through the agent's single variant, as
its snapshot has it, or the published charters while variant reads are off.
    
</dd>
</dl>

<dl>
<dd>

**variantAppId:** `String?` — The App ID of the agent variant reference. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charters.<a href="/Sources/Resources/Charters/ChartersClient.swift">patch</a>(charterReferenceId: String, request: Requests.CharterPatchRequest, requestOptions: RequestOptions?) -> CharterResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update mutable fields on a charter. Only provided fields are modified.

To move a charter within the tree, set `parentCharterId`.
To promote to root level, set `parentCharterId` explicitly to null.

**Status behavior**:
  - Setting `status` to `INACTIVE` applies only to the targeted charter;
    it does not cascade to descendants. However, its descendants will no
    longer be incorporated at runtime.
  - Setting `status` to `ACTIVE` applies only to the targeted charter.
    The caller is responsible for ensuring ancestor charters are also `ACTIVE`
    if the full subtree should be reachable at runtime.

**userRank conflict resolution**: When `userRank` is set to a value already held by a
sibling, siblings at that rank and above are shifted up by 1 (like linked list semantics).
The caller does not need to manage uniqueness explicitly.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.charters.patch(
        charterReferenceId: "cancellation-flow",
        request: .init(
            precondition: .value(Precondition.conversation(
                .init(
                    conversation: 
                )
            )),
            status: .active
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charterReferenceId:** `String` — The reference ID of the charter to patch.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.CharterPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charters.<a href="/Sources/Resources/Charters/ChartersClient.swift">delete</a>(charterReferenceId: String, appId: String?, variantReferenceId: String?, variantAppId: String?, requestOptions: RequestOptions?) -> CharterResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a charter and all of its descendants recursively.

The charter must be set to `INACTIVE` before it can be deleted. This prevents accidental
deletion of active charters. Descendant charters may be in any status — they will be
soft-deleted regardless.

Deleted charters are excluded from list results but can be retrieved by ID for archival purposes.

Deleted charters cannot be modified.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.charters.delete(charterReferenceId: "cancellation-flow")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charterReferenceId:** `String` — The reference ID of the charter to delete.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the charter to delete. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**variantReferenceId:** `String?` 

The reference ID of the agent variant this delete is scoped to. While charters are
versioned for the agent, the deletion is staged in that variant's working set
instead of being applied to the agent's live configuration, and a delete that names
no variant is rejected with `VARIANT_REQUIRED`.

While they aren't, omit this parameter to delete directly from the agent; naming a
variant then is rejected.
    
</dd>
</dl>

<dl>
<dd>

**variantAppId:** `String?` — The App ID of the agent variant named by `variantReferenceId`. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charters.<a href="/Sources/Resources/Charters/ChartersClient.swift">search</a>(request: CharterSearchRequest, requestOptions: RequestOptions?) -> CharterSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search for charters matching the provided filters. Supports filtering by
referenced action IDs and knowledge base IDs to find charters that make
specific context items available.

Returns both ACTIVE and INACTIVE charters (DELETED charters are excluded). Each result is a
summary without `description`, `manual`, `references` or `userRank`; read those with `get`.

Results are ordered by the `sort` field (defaults to CreatedAt). Use `sortDesc`
to control direction (defaults to descending). An empty filter list is
equivalent to omitting the field (no filter applied).

Pagination is limited to the first 10,000 matching charters: `(page + 1) * size` must not
exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to reach
later results.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.charters.search(request: CharterSearchRequest(
        page: 0,
        size: 20
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `CharterSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charters.<a href="/Sources/Resources/Charters/ChartersClient.swift">getAncestors</a>(charterReferenceId: String, appId: String?, variantReferenceId: String?, variantAppId: String?, requestOptions: RequestOptions?) -> CharterAncestorsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Return a flat list containing the specified charter and all of its ancestors
up to the root. Useful for rendering tree context around search results.

Each entry is a full charter, so an ancestor's references and precondition are
readable without a follow-up request per level.

The list is always finite: charter hierarchies are acyclic, so a charter is never its own
ancestor and the walk to the root terminates.

Returns 404 if the charter does not exist or is deleted.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.charters.getAncestors(charterReferenceId: "cancellation-step-1")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charterReferenceId:** `String` — The reference ID of the charter. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the charter. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**variantReferenceId:** `String?` 

The agent variant reference ID to read the ancestors through. Its staged edits are
included: a charter with a staged edit is read at that edit, a charter created in the
variant is included, and a charter deleted in the variant, whether the delete is
staged or already in its snapshot, is a 404, as is one the variant doesn't carry. If
not provided, the request is rejected with `VARIANT_REQUIRED` while charters are
versioned for the agent, and otherwise reads through the agent's single variant, as
its snapshot has it, or the published charters while variant reads are off.
    
</dd>
</dl>

<dl>
<dd>

**variantAppId:** `String?` — The App ID of the agent variant reference. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charters.<a href="/Sources/Resources/Charters/ChartersClient.swift">listChildren</a>(request: CharterListChildrenRequest, requestOptions: RequestOptions?) -> CharterListChildrenResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Batch fetch direct children of the specified parent charters. Returns one
group per requested parent in the same order as parentIds, with grandchild
IDs populated on each child for expandability signals.

Pass an empty parentIds list to fetch all root-level charters for the agent.
Intended to be used for easy BFS traversal, though calling with parents
at mixed levels are allowed. Roots and specific parents cannot be mixed
in one request.

DELETED charters are never returned.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.charters.listChildren(request: CharterListChildrenRequest(
        parentIds: []
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `CharterListChildrenRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ConversationKickoffs
<details><summary><code>client.conversationKickoffs.<a href="/Sources/Resources/ConversationKickoffs/ConversationKickoffsClient.swift">createOrUpdate</a>(request: Requests.CreateConversationKickoffRequest, requestOptions: RequestOptions?) -> ConversationKickoff</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Register or update one of the calling app's Conversation Kickoffs for this agent. An app may
hold multiple independent installs, and any number of an agent's kickoffs may run at once.

A newly installed kickoff starts inactive, so installing one never changes an agent's
behaviour on its own. Updating an existing one rewrites its name and description and leaves
its status alone, so re-registering on every install refresh never deactivates a kickoff
that is already live. Use the capability APIs to activate it, and to read, search or delete
it afterwards.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversationKickoffs.createOrUpdate(request: .init(
        kickoffId: EntityIdBase(
            referenceId: "greet-returning-customer"
        ),
        name: "Greet returning customer",
        description: "Looks up the customer's open orders before the agent's first reply"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CreateConversationKickoffRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversationKickoffs.<a href="/Sources/Resources/ConversationKickoffs/ConversationKickoffsClient.swift">patch</a>(kickoffReferenceId: String, request: Requests.PatchConversationKickoffRequest, requestOptions: RequestOptions?) -> ConversationKickoff</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a Conversation Kickoff's Function binding: bind it to another version of its
Function, such as a newer release or an earlier one, or unbind it.

The `appId` field can be provided to update a kickoff owned by a different app. All other
fields overwrite the existing value only if provided.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversationKickoffs.patch(
        kickoffReferenceId: "kickoffReferenceId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**kickoffReferenceId:** `String` — The reference ID of the Conversation Kickoff to patch.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchConversationKickoffRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Conversation
<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">initialize</a>(request: ConversationRequest, requestOptions: RequestOptions?) -> InitializeConversationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Initialize a new conversation.
Only required if the ask request wishes to supply conversation level data or when syncing to external systems.

Conversations can not be modified using this API. If the conversation already exists then the existing conversation will be returned.

The conversation belongs to the calling app. Whether it is a simulation is fixed here, when it is created: pass
`simulationContext` to make it one.

After initialization,
- metadata can be changed using the `updateConversationMetadata` API.
- messages can be added to the conversation with the `appendNewMessages`, `askSync` or `ask` APIs.

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.initialize(request: ConversationRequest(
        conversationId: EntityIdBase(
            referenceId: "conversation-0"
        ),
        messages: []
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ConversationRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">patch</a>(conversationId: String, request: ConversationPatchRequest, requestOptions: RequestOptions?) -> ConversationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update mutable conversation fields.

The `appId` field can be provided to update a conversation owned by a different app.
All other fields will overwrite the existing value on the conversation only if provided.

A closed conversation (`open` set to false) cannot be reopened: a patch setting `open` to true
returns a 400. Its other fields can still be patched.

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.patch(
        conversationId: "conversation-0",
        request: ConversationPatchRequest(
            llmEnabled: true
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of the conversation to patch
    
</dd>
</dl>

<dl>
<dd>

**request:** `ConversationPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">get</a>(conversationId: String, appId: String?, translationLanguage: String?, includeLogic: Bool?, requestOptions: RequestOptions?) -> ConversationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a conversation with its messages. Search results have no messages, so get each
conversation you need to review before you say why the agent answered as it did.

<Note>**Required permission:** `read:conversations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.get(conversationId: "conversationId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of the conversation to get
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the conversation to get. If not provided the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**translationLanguage:** `String?` — The language to translate the conversation analysis into
    
</dd>
</dl>

<dl>
<dd>

**includeLogic:** `Bool?` — Whether to return `logic` on each message. Defaults to `true`. Pass `false` to leave it out, which makes the response much smaller. On a bot message, its `knowledge` item lists the documents the agent reviewed and used, including ones without a URL that `metadata.sources` leaves out. On a user message, its `piiRedactions` lists the parts of the text that PII redaction masked and the category that matched each, so keep the default when you need to say why a message shows as masked.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">delete</a>(conversationId: String, appId: String?, reason: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Wipes the user content from a conversation.
The conversation and its ID still exist afterwards, and so does its non-content data, so it still counts in metrics.
The conversation is sealed against further writes as soon as this call returns: adding or changing messages fails with `409 Conflict`, and so does deleting it again once the wipe has finished.
The call answers `202 Accepted` and the wipe finishes on its own shortly after. Until it does, getting or searching the conversation can still return its original message text.

Simulation conversations will no longer be visible in search results nor metrics.
Non-simulation conversations remain visible; they cannot be fully removed from the system.

<Warning>This is a destructive operation and cannot be undone. <br/><br/>
What is wiped: the conversation's `subject` and `analysis.agentResponse` are cleared, and `analysis.userRequest` is replaced with `reason`.
Every message's text, from the user and the agent alike, is replaced with `reason`, and its attachments and attachment warnings, follow-up questions, backend LLM prompt and history, the data actions returned, and action arguments are cleared.
Evaluation results for the conversation are deleted, the payloads recorded on its trigger and action executions are cleared, and the message recorded on each of its Conversation Kickoff executions is cleared. <br/><br/>
What is kept: the conversation's metadata, each message's charts, structured answer and app-supplied metadata, the conversation's intelligent field values, its feedback and events, and the users who took part. To wipe a user's data, use `DELETE /users/{userId}` or `DELETE /agentusers/{agentUserId}`.</Warning>

<Note>**Required permission:** `delete:conversations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.delete(
        conversationId: "conversation-0",
        reason: "GDPR deletion request 1234."
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of the conversation to delete
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the conversation to delete. If not provided the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**reason:** `String` — The reason for deleting the conversation. It replaces the text of every message in the conversation, and the conversation's `analysis.userRequest`.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">appendNewMessages</a>(conversationId: String, request: [ConversationMessageRequest], requestOptions: RequestOptions?) -> ConversationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Append messages to an existing conversation. The conversation must be initialized first. If a message with the same ID already exists, it will be ignored. Messages do not allow modification.

A closed conversation (`open` set to false) takes no new messages and returns a 400.

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.appendNewMessages(
        conversationId: "conversationId",
        request: [
            ConversationMessageRequest(
                userId: EntityIdBase(
                    referenceId: "x"
                ),
                text: "text",
                userMessageType: .user,
                conversationMessageId: EntityIdBase(
                    referenceId: "x"
                )
            ),
            ConversationMessageRequest(
                userId: EntityIdBase(
                    referenceId: "x"
                ),
                text: "text",
                userMessageType: .user,
                conversationMessageId: EntityIdBase(
                    referenceId: "x"
                )
            )
        ]
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of the conversation to append messages to
    
</dd>
</dl>

<dl>
<dd>

**request:** `[ConversationMessageRequest]` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">ask</a>(conversationId: String, request: AskRequest, requestOptions: RequestOptions?) -> ConversationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated: use `askSync`, which takes the same request and returns only the agent's reply instead of the
whole conversation.

Get an answer from Maven for a given user question. If the user question or its answer already exists,
they will be reused and will not be updated. Messages do not allow modification once generated.

If no conversation with this ID exists for the calling app, `ask` creates one, and it is live, not a simulation:
its actions run against real systems. To test without acting on real systems, call `initialize` first with a
`simulationContext` whose `defaultActionBehavior` is a `fixedResponse`. The lookup uses the calling app only, so
the ID of a conversation another app created starts a new conversation under the calling app rather than
continuing that one.

The response leaves out each message's `logic`. Its `summary` and `analysis` are calculated on a delay, so they
may not reflect this answer yet (for example `summary.matchedCharterIds` or `analysis.intelligentFieldValues`);
read them later with `get`.

A closed conversation (`open` set to false) takes no new questions and returns a 400.

Concurrency Behavior:
- If another API call is made for the same user question while a response is mid-stream, partial answers may be returned.
- The second caller will receive a truncated or partial response depending on where the first stream is in its processing. The first caller's stream will remain unaffected and continue delivering the full response.

Known Limitation:
- The API does not currently expose metadata indicating whether a response or message is incomplete. This will be addressed in a future update.

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.ask(
        conversationId: "conversation-0",
        request: AskRequest(
            conversationMessageId: EntityIdBase(
                referenceId: "message-0"
            ),
            text: "How do I reset my password?",
            attachments: [
                AttachmentRequest(
                    type: "image/png",
                    content: "iVBORw0KGgo..."
                )
            ],
            transientData: [
                "userToken": "abcdef123", 
                "queryApiKey": "foobar456"
            ],
            timezone: "America/New_York",
            userId: EntityIdBase(
                referenceId: "user-0"
            )
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of a new or existing conversation to use as context for the question
    
</dd>
</dl>

<dl>
<dd>

**request:** `AskRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">askSync</a>(conversationId: String, request: AskRequest, requestOptions: RequestOptions?) -> BotMessage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an answer from Maven for a given user question, and return only the agent's reply to it. It takes the same
request as `ask`, which returns the whole conversation. If the user question or its answer already
exists, they will be reused and will not be updated.

If no conversation with this ID exists for the calling app, `askSync` creates one, and it is live, not a
simulation: its actions run against real systems. To test without acting on real systems, call `initialize`
first with a `simulationContext` whose `defaultActionBehavior` is a `fixedResponse`. The lookup uses only the calling
app. An ID from another app's conversation starts a new conversation under the calling app.

The reply has no `logic`. To read the `logic`, the `summary` or the `analysis`, call `get`.

A closed conversation (`open` set to false) takes no new questions and returns a 400. A conversation with
`llmEnabled` set to false records the question and returns a 400, since the agent writes no reply.

Concurrency Behavior:
- If another API call is made for the same user question while a response is mid-stream, partial answers may be returned.
- The second caller will receive a truncated or partial response depending on where the first stream is in its processing. The first caller's stream will remain unaffected and continue delivering the full response.

Known Limitation:
- The API does not currently expose metadata indicating whether a response or message is incomplete. This will be addressed in a future update.

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.askSync(
        conversationId: "conversation-0",
        request: AskRequest(
            conversationMessageId: EntityIdBase(
                referenceId: "message-0"
            ),
            text: "How do I reset my password?",
            attachments: [
                AttachmentRequest(
                    type: "image/png",
                    content: "iVBORw0KGgo..."
                )
            ],
            transientData: [
                "userToken": "abcdef123", 
                "queryApiKey": "foobar456"
            ],
            timezone: "America/New_York",
            userId: EntityIdBase(
                referenceId: "user-0"
            )
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of a new or existing conversation to use as context for the question
    
</dd>
</dl>

<dl>
<dd>

**request:** `AskRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">askStream</a>(conversationId: String, request: AskRequest, requestOptions: RequestOptions?) -> JSONValue</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an answer from Maven for a given user question with a streaming response. The response will be sent as a stream of events.
The text portions of stream responses should be concatenated to form the full response text.
Action and metadata events should overwrite past data and do not need concatenation.

If no conversation with this ID exists for the calling app, `askStream` creates one, and it is live, not a
simulation: its actions run against real systems. To test without acting on real systems, call `initialize`
first with a `simulationContext` whose `defaultActionBehavior` is a `fixedResponse`. The lookup uses the calling
app only, so the ID of a conversation another app created starts a new conversation under the calling app rather
than continuing that one.

If the user question or its answer already exists, they will be reused and will not be updated.
Messages do not allow modification once generated.

A closed conversation (`open` set to false) takes no new questions and returns a 400.

Concurrency Behavior:
- If another API call is made for the same user question while a response is mid-stream, partial answers may be returned.
- The second caller will receive a truncated or partial response depending on where the first stream is in its processing. The first caller's stream will remain unaffected and continue delivering the full response.

Known Limitation:
- The API does not currently expose metadata indicating whether a response or message is incomplete. This will be addressed in a future update.

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.askStream(
        conversationId: "conversation-0",
        request: AskRequest(
            conversationMessageId: EntityIdBase(
                referenceId: "message-0"
            ),
            text: "How do I reset my password?",
            attachments: [
                AttachmentRequest(
                    type: "image/png",
                    content: "iVBORw0KGgo..."
                )
            ],
            transientData: [
                "userToken": "abcdef123", 
                "queryApiKey": "foobar456"
            ],
            timezone: "America/New_York",
            userId: EntityIdBase(
                referenceId: "user-0"
            )
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of a new or existing conversation to use as context for the question
    
</dd>
</dl>

<dl>
<dd>

**request:** `AskRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">connectVoice</a>(conversationId: String, request: ConnectVoiceRequest, requestOptions: RequestOptions?) -> ConnectVoiceResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

<Warning>**In development.** Voice calls are an early release. The protocols, limits and
behavior can change before general availability.</Warning>

For how calls work end to end, see [Voice Calls](/docs/api-reference/api-reference/conversation/voice).

Returns a credential that connects one voice call to a conversation. The caller speaks as `userId`, and the
agent answers by voice, in the same conversation that `ask`, `askSync` and `askStream` use.

It checks what `ask` checks. If no conversation with this ID exists for the calling app, `connectVoice` creates
one, as `ask` does. A closed conversation (`open` set to false) returns a 400. Voice and text conversations
stay apart: a call connects only to a new conversation, a conversation with no messages, or a conversation
that already had a call. Any other conversation returns a 400. A conversation with a `users`
audience takes calls only from its members. With a person's own token, `userId` is the person's own ID, as in
`ask`, and the call speaks as them.

Call this endpoint from your server and give `token` and `connectUrl` to the client that carries the audio.
Never send your app secret to a browser.

Connect before `expiresAt`. A token connects one call only. A call that is already connected keeps going
after `expiresAt`. A client that loses its connection asks your server for a new token and connects again.

Each protocol uses the token in its own way:
- **WEBRTC**: `connectUrl` is a WHIP endpoint (RFC 9725). POST your SDP offer to it with
  `Authorization: Bearer <token>` and `Content-Type: application/sdp`. The `201` response holds
  the SDP answer. To hang up, send `DELETE` to the URL in its `Location` header. To get the
  call's transcript and speech events, open a data channel with the label `events` in the offer.
  It carries the server messages of the realtime conversations WebSocket, except audio and marks.
- **WEBSOCKET**: `connectUrl` is a `wss://` URL. Open a WebSocket to it with the token in the
  `token` query parameter, because a browser cannot set headers on a WebSocket. Then send the
  messages of the realtime conversations WebSocket. The token works only once, so a URL that
  a log keeps cannot connect another call.
- **SIP**: `connectUrl` is a SIP URI. Send an INVITE to it with the token in the `X-Maven-Token`
  header.

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.connectVoice(
        conversationId: "conversationId",
        request: ConnectVoiceRequest(
            protocol: .webrtc,
            userId: EntityIdBase(
                referenceId: "x"
            )
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of a new or existing conversation to connect the call to
    
</dd>
</dl>

<dl>
<dd>

**request:** `ConnectVoiceRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">categorize</a>(conversationId: String, requestOptions: RequestOptions?) -> CategorizationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated. Set the agent's `categoryIntelligentFieldId` and read that intelligent field's value instead.

Uses an LLM flow to categorize the conversation.

Returns a 400 for new agents and for any agent with a `categoryIntelligentFieldId`. Their conversation categories come only from that intelligent field: read the field's value, or react to it changing with an `EVENT_CREATED` trigger on the `INTELLIGENT_FIELD_VALUE_CHANGED` system event.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.categorize(conversationId: "conversationId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of the conversation to categorize
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">createFeedback</a>(request: FeedbackRequest, requestOptions: RequestOptions?) -> Feedback</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated. Use the Create events API instead, which records feedback as a user event:
emit a `USER` event with an `eventName` of `BUTTON_CLICKED` for thumbs up/down or
`TEXT_INSERTED` for inserts.

Update feedback or create it if it doesn't exist.

Once the conversation has been deleted, the request can be refused with `409 Conflict`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.createFeedback(request: FeedbackRequest(
        type: .thumbsUp,
        text: "Great answer!",
        feedbackId: EntityIdBase(
            referenceId: "feedback-0"
        ),
        conversationId: EntityIdBase(
            referenceId: "conversation-0"
        ),
        conversationMessageId: EntityIdBase(
            referenceId: "message-1"
        ),
        userId: EntityIdBase(
            referenceId: "user-0"
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `FeedbackRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">submitActionForm</a>(conversationId: String, request: SubmitActionFormRequest, requestOptions: RequestOptions?) -> ConversationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Submit a filled out action form.
Action forms can not be submitted more than once, attempting to do so will result in an error.

Additionally, form submission is only allowed when the form is the last message in the conversation.
Forms should be disabled in surface UI if a conversation continues and they remain unsubmitted.

A form cannot be submitted on a closed conversation (`open` set to false): that returns a 400.

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.submitActionForm(
        conversationId: "conversationId",
        request: SubmitActionFormRequest(
            actionFormId: "actionFormId",
            parameters: [
                "parameters": ActionFormRequestParamValue.jsonValue(
                    .object([
                        "key": .string("value")
                    ])
                )
            ]
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of a conversation the form being submitted belongs to
    
</dd>
</dl>

<dl>
<dd>

**request:** `SubmitActionFormRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">addConversationMetadata</a>(conversationId: String, request: [String: String], requestOptions: RequestOptions?) -> [String: String]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Replaced by `updateConversationMetadata`.

Adds metadata to an existing conversation. If a metadata field already exists, it will be overwritten.

When a metadata size limit is enforced for the agent, each entry may be at most 8,192 bytes by default, counting the key and value together, plus one byte, in UTF-8. A larger entry returns a 400 that names the key.

A closed conversation (`open` set to false) takes no new metadata and returns a 400.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.addConversationMetadata(
        conversationId: "conversationId",
        request: [
            "string": "string"
        ]
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of a conversation the metadata being added belongs to
    
</dd>
</dl>

<dl>
<dd>

**request:** `[String: String]` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">updateConversationMetadata</a>(conversationId: String, request: UpdateMetadataRequest, requestOptions: RequestOptions?) -> ConversationMetadata</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update metadata supplied by the calling application for an existing conversation.
Does not modify metadata saved by other apps.

The values are saved under the calling app, whichever app the conversation belongs to. For
example, a custom capability's writes go under the agent's default app. Read them back from
`allMetadata` of `get`, keyed by that app's ID. A Charter's conversation metadata rule reads
every app's metadata merged, and the conversation's own app wins when two apps set one key.

If a metadata field already exists for the calling app, it will be overwritten.
If it does not exist, it will be added. Will not remove metadata fields.

Returns all metadata saved by any app on the conversation.

A closed conversation (`open` set to false) takes no new metadata and returns a 400.

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.updateConversationMetadata(
        conversationId: "conversation-0",
        request: UpdateMetadataRequest(
            appId: "conversation-owning-app",
            values: [
                "key": "newValue"
            ]
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — The ID of the conversation to modify metadata for
    
</dd>
</dl>

<dl>
<dd>

**request:** `UpdateMetadataRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">search</a>(request: ConversationsSearchRequest, requestOptions: RequestOptions?) -> ConversationsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search conversations. A result is a preview: it has the conversation's analysis but no
messages, so it does not show what the agent said or which knowledge and actions it used.
Before you say why the agent answered as it did, or suggest how to fix the agent, read each
conversation you draw on with `conversation.get`.

Simulations, such as conversations from the Simulator or a scenario run, are left out unless
`filter.simulationFilter` is `SIMULATIONS` or `ALL`.

To count conversations or follow a trend, use `analytics.getConversationTable` or
`analytics.getConversationChart`. They return only the numbers. Search returns each
conversation with its analysis and intelligent field values, so one page of 25 can be more
than 50,000 characters.

Pagination is limited to the first 10,000 matching conversations: `(page + 1) * size` must
not exceed 10,000, and a request beyond that is rejected with a 400. To read past the
10,000th result, use `searchCursor`.

`searchCursor` orders results by creation time and has no `sort` field. Its defaults differ
from `search` in two ways:
- Without `sort`, `search` returns the oldest conversations first. `searchCursor` returns the
  newest first unless `sortDesc` is `false`.
- Without a `filter`, `search` returns conversations of every `billable` value.
  `searchCursor` leaves out `INELIGIBLE` ones unless `filter.billable` includes it; a `resolutionStatus` filter replaces that default.

<Note>**Required permission:** `read:conversations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.search(request: ConversationsSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ConversationsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">searchCursor</a>(request: ConversationsCursorSearchRequest, requestOptions: RequestOptions?) -> ConversationsCursorSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search conversations using cursor pagination, which can read past the 10,000th result that
`search` cannot reach.

Results are ordered by conversation creation time. Start with no `cursor`, then pass each
response's `nextCursor` back unchanged until the response omits it. Keep every other field
identical for the whole traversal — changing the filter, size, or sort direction mid-way is
rejected rather than silently restarting you at the beginning.

`nextCursor` is the only reliable end-of-results signal. Do not stop early because a page
came back with fewer conversations than you asked for: that happens legitimately, and more
pages may still remain.

<Note>**Required permission:** `read:conversations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.searchCursor(request: ConversationsCursorSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ConversationsCursorSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">export</a>(request: ConversationsSearchRequest, requestOptions: RequestOptions?) -> Data</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Export conversations to a CSV file.

This will output a summary of each conversation that matches the supplied filter. Only the first 10,000 matching conversations can be exported: `(page + 1) * size` must not exceed 10,000, and a request beyond that is rejected with a 400.

For most use cases it is recommended to use the `search` API instead and convert the JSON response to your desired format.
The CSV format may change over time and should not be relied upon by code consumers.

<Note>**Required permission:** `read:conversations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.export(request: ConversationsSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ConversationsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation.<a href="/Sources/Resources/Conversation/ConversationClient.swift">deliverMessage</a>(request: DeliverMessageRequest, requestOptions: RequestOptions?) -> DeliverMessageResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deliver a message to a user or conversation.

Send `content` with `contentType: message` to deliver a message as written, or `contentType: ask`
to have the agent take a `WELCOME` or `PROACTIVE` turn and deliver its reply. Either way the app
that owns the conversation receives the message through its `handleMessage` hook.

A closed conversation (`open` set to false) takes no new messages and returns a 400.

To reach a user rather than a known conversation, send `type: user`. The message goes to one of that
user's open conversations, chosen as described on `appIds`. The response's `conversationId` names the
conversation it went to.

<Warning>
Currently, messages can only be successfully delivered to conversations with the `ASYNC` capability.
Delivering to a user only reaches a conversation that already exists, unless `openConversation` is set
and one of the apps in `appIds` opens a new one.
</Warning>

<Warning>
Retrying a delivery is not supported. Sending the same `conversationMessageId` again saves the message, or an
`ask`'s reply, only once in a conversation, but calls the app's `handleMessage` hook again each time. With
`type: user`, a repeat can also go to a different conversation if the user's conversations changed in between,
so the message is saved and delivered twice.
</Warning>

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.conversation.deliverMessage(request: DeliverMessageRequest.conversation(
        .init(
            content: DeliverContent.message(
                .init(
                    userId: EntityIdBase(
                        referenceId: "human-agent-0"
                    ),
                    text: "Hi, I'm Priya. I can help with your refund.",
                    userMessageType: .humanAgent,
                    conversationMessageId: EntityIdBase(
                        referenceId: "message-0"
                    )
                )
            ),
            conversationId: EntityIdWithoutAgent(
                type: .conversation,
                appId: "chat-app",
                referenceId: "conversation-0"
            )
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `DeliverMessageRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Customers
<details><summary><code>client.customers.<a href="/Sources/Resources/Customers/CustomersClient.swift">search</a>(request: CustomersSearchRequest, requestOptions: RequestOptions?) -> CustomersSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search customers of an agent.

Pagination is limited to the first 10,000 matching customers: `(page + 1) * size` must not
exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to reach
later results.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.customers.search(request: CustomersSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `CustomersSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.customers.<a href="/Sources/Resources/Customers/CustomersClient.swift">createOrUpdate</a>(request: CustomerRequest, requestOptions: RequestOptions?) -> CustomerResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a customer of an agent or create it if it doesn't exist. In case of an update, fields not provided (e.g., description, status) will be preserved.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.customers.createOrUpdate(request: CustomerRequest(
        customerId: EntityIdBase(
            referenceId: "acme"
        ),
        name: "Acme Corporation"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `CustomerRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.customers.<a href="/Sources/Resources/Customers/CustomersClient.swift">get</a>(customerReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> CustomerResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a customer by its supplied ID

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.customers.get(customerReferenceId: "acme")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**customerReferenceId:** `String` — The reference ID of the customer to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the customer to get. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.customers.<a href="/Sources/Resources/Customers/CustomersClient.swift">patch</a>(customerReferenceId: String, request: CustomerPatchRequest, requestOptions: RequestOptions?) -> CustomerResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update mutable customer fields

The `appId` field can be provided to update a customer owned by a different app.
All other fields will overwrite the existing value on the customer only if provided.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.customers.patch(
        customerReferenceId: "customerReferenceId",
        request: CustomerPatchRequest(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**customerReferenceId:** `String` — The reference ID of the customer to update. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**request:** `CustomerPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Events
<details><summary><code>client.events.<a href="/Sources/Resources/Events/EventsClient.swift">create</a>(request: EventRequest, requestOptions: RequestOptions?) -> EventResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a new event. Events are immutable, so a create that reuses the `referenceId` of an
existing event in the same app is rejected with a 409 and leaves that event unchanged.

Once a conversation has been deleted, an event that references it, or one of its messages,
can be refused with a `409 Conflict`.

Keep the event's `id.referenceId` to 191 characters or fewer. A longer one can make the
event's ID too long to store, and the create is then rejected with a 400.

<Note>**Required permission:** `ask:agent`. An event with `executionMode: SIMULATION` also needs `create:simulations`.</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.events.create(request: EventRequest.userEvent(
        .init(
            id: EntityIdBase(
                referenceId: "x"
            ),
            eventName: .buttonClicked,
            userInfo: EventUserInfoBase(
                id: EntityIdBase(
                    referenceId: "x"
                )
            )
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `EventRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.events.<a href="/Sources/Resources/Events/EventsClient.swift">search</a>(request: EventsSearchRequest, requestOptions: RequestOptions?) -> EventsSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search events.

Called without an agent (an empty `X-Agent-Id`), it searches the organization's own events
instead: those that belong to the organization and to none of its agents, never its agents'
events. Filters that only user or agent events can match (`userEventNames`, `agentUserIds`,
`legacyFeedbackTypes`, `hasEventText: true`) match none of them. `references` may name only
the organization's agents, by the IDs the agents API returns, and finds the events that
reference them, such as an agent's `AGENT_CREATED`. Any other reference is rejected with a
400.

Pagination is limited to the first 10,000 matching events: `(page + 1) * size` must not
exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to reach
later results.

<Note>**Required permission:** `read:events`. Called without an agent (an empty `X-Agent-Id`), it needs `read:organization` instead.</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.events.search(request: EventsSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `EventsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.events.<a href="/Sources/Resources/Events/EventsClient.swift">get</a>(eventId: String, appId: String, requestOptions: RequestOptions?) -> EventResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieve details of a specific Event item by its ID.

Called without an agent (an empty `X-Agent-Id`), it gets one of the organization's own events
instead, never one of its agents' events.

<Note>**Required permission:** `read:events`. Called without an agent (an empty `X-Agent-Id`), it needs `read:organization` instead.</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.events.get(
        eventId: "eventId",
        appId: "appId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**eventId:** `String` — The ID of the Event to get.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String` — The App ID of the Event to retrieve
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.events.<a href="/Sources/Resources/Events/EventsClient.swift">export</a>(request: EventsSearchRequest, requestOptions: RequestOptions?) -> Data</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Export events to a CSV file.

This will output a summary of each event that matches the supplied filter. Only the first 10,000 matching events can be exported: `(page + 1) * size` must not exceed 10,000, and a request beyond that is rejected with a 400. For most use cases it is recommended to use the search API instead and convert the JSON response to your desired format. The CSV format may change over time and should not be relied upon by code consumers. The CSV's `createdBy` column is the display name of the user the event is about, not the event's `createdBy`, which names who recorded it.

<Note>**Required permission:** `read:events`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.events.export(request: EventsSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `EventsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Functions
<details><summary><code>client.functions.<a href="/Sources/Resources/Functions/FunctionsClient.swift">createOrUpdate</a>(request: FunctionRequest, requestOptions: RequestOptions?) -> FunctionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create or update a function in the app named by `functionId.appId`. The `X-Organization-Id`
organization must be the app's owning organization. A new function has no versions until one
is created.

So the app can't be one you only installed, or one that calls on your behalf, such as the
Maven MCP server's own app `mcp`: naming one returns 404. Put an agent's functions in its
own app, which `apps.search` lists and whose ID usually ends in `-default`.

The call is idempotent: a function with this ID is returned unchanged, and a request naming a
different `functionType` than the function's is a 409. When no function has this ID,
including when one with this ID was deleted, a new function is created with no versions and
no published version. Reusing a deleted function's ID keeps its `functionType`: a request
naming another type is a 409.

<Note>**Required permission:** `edit:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.functions.createOrUpdate(request: FunctionRequest(
        functionId: EntityIdWithoutAgent(
            type: .function,
            appId: "my-billing-system",
            referenceId: "get-balance"
        ),
        functionType: .action
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `FunctionRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.functions.<a href="/Sources/Resources/Functions/FunctionsClient.swift">get</a>(functionReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> FunctionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a function by its reference ID. A deleted function returns 404. Only the app's owning
organization, named by `X-Organization-Id`, can read it; any other organization gets 404,
including one that has the app installed.

<Note>**Required permission:** `read:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.functions.get(
        functionReferenceId: "get-balance",
        appId: "my-billing-system"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**functionReferenceId:** `String` — The reference ID of the function to get.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the function to get. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.functions.<a href="/Sources/Resources/Functions/FunctionsClient.swift">patch</a>(functionReferenceId: String, appId: String?, request: Requests.FunctionPatchRequest, requestOptions: RequestOptions?) -> FunctionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Set a function's status to ACTIVE or INACTIVE. An INACTIVE function can still be read, and
capabilities pinned to its versions keep running them, but no version can be created or
published for it until it is ACTIVE again. DELETED is rejected; use `delete` instead.

A function that a capability still uses can't be made INACTIVE, and the request is rejected
with 409. The `X-Organization-Id` organization must be the app's owning organization.

<Note>**Required permission:** `edit:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.functions.patch(
        functionReferenceId: "get-balance",
        appId: "my-billing-system",
        request: .init(status: .active)
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**functionReferenceId:** `String` — The reference ID of the function to update.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the function to update. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.FunctionPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.functions.<a href="/Sources/Resources/Functions/FunctionsClient.swift">delete</a>(functionReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> FunctionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a function and return it as it was before the delete. Afterwards `get` returns 404
for its ID, search leaves it out, and deleting it again returns 404. `createOrUpdate` with
its ID creates a new function that shares none of its versions. Capabilities pinned to its
versions keep running them. A function that a capability still uses can't be deleted, and
the request is rejected with 409. The `X-Organization-Id` organization must be the app's
owning organization.

<Note>**Required permission:** `edit:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.functions.delete(
        functionReferenceId: "get-balance",
        appId: "my-billing-system"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**functionReferenceId:** `String` — The reference ID of the function to delete.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the function to delete. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.functions.<a href="/Sources/Resources/Functions/FunctionsClient.swift">search</a>(request: FunctionsSearchRequest, requestOptions: RequestOptions?) -> FunctionsSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search the functions belonging to an app, newest first by default. Only ACTIVE functions
are returned unless `statuses` says otherwise, and deleted functions are never returned.
Only the app's owning organization, named by `X-Organization-Id`, can search them; any
other organization gets 404.

<Note>**Required permission:** `read:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.functions.search(request: FunctionsSearchRequest(
        appId: "my-billing-system"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `FunctionsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.functions.<a href="/Sources/Resources/Functions/FunctionsClient.swift">createVersion</a>(functionReferenceId: String, request: Requests.FunctionVersionRequest, requestOptions: RequestOptions?) -> FunctionVersionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deploy a new immutable version from the code and parameters given. A function's first version
is published; later versions are drafts until `publish` selects one. A deleted function
returns 404, and an INACTIVE one returns 400. The `X-Organization-Id` organization must be
the app's owning organization.

<Note>**Required permission:** `edit:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.functions.createVersion(
        functionReferenceId: "get-balance",
        request: .init(
            appId: "my-billing-system",
            code: "export default async ({params}) => ({balance: 42, accountId: params.accountId})",
            parameters: [
                "accountId": .string
            ]
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**functionReferenceId:** `String` — The reference ID of the function to add a version to.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.FunctionVersionRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.functions.<a href="/Sources/Resources/Functions/FunctionsClient.swift">getVersion</a>(functionReferenceId: String, versionReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> FunctionVersionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a version, including its code, drafts included. A deleted function's versions are not
reachable here and return 404. Only the app's owning organization, named by
`X-Organization-Id`, can read it; any other organization gets 404.

<Note>**Required permission:** `read:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.functions.getVersion(
        functionReferenceId: "get-balance",
        versionReferenceId: "functionversion_k3x9q2m7p1v8w4z6",
        appId: "my-billing-system"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**functionReferenceId:** `String` — The reference ID of the function.
    
</dd>
</dl>

<dl>
<dd>

**versionReferenceId:** `String` — The reference ID of the version to get.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the function. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.functions.<a href="/Sources/Resources/Functions/FunctionsClient.swift">searchVersions</a>(functionReferenceId: String, request: FunctionVersionsSearchRequest, requestOptions: RequestOptions?) -> FunctionVersionsSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List a function's versions without their code, newest first by default, drafts included. A
deleted function returns 404. Only the app's owning organization, named by
`X-Organization-Id`, can list them; any other organization gets 404.

<Note>**Required permission:** `read:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.functions.searchVersions(
        functionReferenceId: "get-balance",
        request: FunctionVersionsSearchRequest(
            appId: "my-billing-system"
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**functionReferenceId:** `String` — The reference ID of the function whose versions to list.
    
</dd>
</dl>

<dl>
<dd>

**request:** `FunctionVersionsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.functions.<a href="/Sources/Resources/Functions/FunctionsClient.swift">publish</a>(functionReferenceId: String, request: PublishFunctionRequest, requestOptions: RequestOptions?) -> FunctionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Release a version and make it the function's published version, which new
installations use. Capabilities keep running the version they are pinned to. A deleted
function returns 404, and an INACTIVE one returns 400. The `X-Organization-Id` organization
must be the app's owning organization.

<Note>**Required permission:** `edit:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.functions.publish(
        functionReferenceId: "get-balance",
        request: PublishFunctionRequest(
            appId: "my-billing-system",
            versionId: EntityIdWithoutAgent(
                type: .functionVersion,
                appId: "my-billing-system",
                referenceId: "functionversion_k3x9q2m7p1v8w4z6"
            )
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**functionReferenceId:** `String` — The reference ID of the function to publish.
    
</dd>
</dl>

<dl>
<dd>

**request:** `PublishFunctionRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.functions.<a href="/Sources/Resources/Functions/FunctionsClient.swift">execute</a>(functionReferenceId: String, request: ExecuteFunctionRequest, requestOptions: RequestOptions?) -> ExecuteFunctionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Invoke a version with caller-supplied parameters, so a draft can be exercised before it is
published. Only the app's owning organization, named by `X-Organization-Id`, can execute it;
any other organization gets 404, including one that has the app installed. The app must be
installed on the `X-Agent-Id` agent, which is required, and the run uses that installation's
settings; otherwise the request returns 404. A preinstalled app runs with empty settings on
an agent where it has no installation. A deleted function returns 404, though capabilities
pinned to its versions keep running them, and a version that is not deployed returns 400. A
parameter the version does not declare, or a value whose JSON type differs from the declared
one, returns 400 before the function runs. An error thrown by the function's own code is
returned with status ERROR and its message in `errorMessage`.

<Note>**Required permission:** `edit:apps`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.functions.execute(
        functionReferenceId: "get-balance",
        request: ExecuteFunctionRequest(
            appId: "my-billing-system",
            parameters: [
                "accountId": .string("acct_123")
            ],
            context: [
                "conversationId": .string("conversation_123")
            ]
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**functionReferenceId:** `String` — The reference ID of the function to execute.
    
</dd>
</dl>

<dl>
<dd>

**request:** `ExecuteFunctionRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Inbox
<details><summary><code>client.inbox.<a href="/Sources/Resources/Inbox/InboxClient.swift">search</a>(request: InboxSearchRequest, requestOptions: RequestOptions?) -> InboxSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieve a paginated list of inbox items for an agent.

Pagination is limited to the first 10,000 matching inbox items: `(page + 1) * size` must not
exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to reach
later results.

<Note>**Required permission:** `read:agents`. A search whose results include a Duplicate Documents item also needs `read:documents`.</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.inbox.search(request: InboxSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `InboxSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inbox.<a href="/Sources/Resources/Inbox/InboxClient.swift">createOrUpdate</a>(request: InboxItemCreateRequest, requestOptions: RequestOptions?) -> InboxItem</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update an inbox item or create it if it doesn't exist.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.inbox.createOrUpdate(request: InboxItemCreateRequest(
        inboxItemId: EntityIdBase(
            referenceId: "todo-item-1"
        ),
        status: .open,
        severity: .high,
        metadata: [
            "key": "value"
        ],
        title: "Todo Item",
        description: "This is the first todo item.",
        externalUrl: "todo.com"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `InboxItemCreateRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inbox.<a href="/Sources/Resources/Inbox/InboxClient.swift">patch</a>(inboxItemId: String, request: Requests.InboxItemPatchRequest, requestOptions: RequestOptions?) -> InboxItem</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update mutable inbox item fields. Only supported for custom inbox items.

The `appId` field can be provided to update a inbox item owned by a different app.
All other fields will overwrite the existing value on the inbox item only if provided.

When the person finishes one of a custom item's `fixes`, set `status` to `USER_RESOLVED`.

<Note>**Required permission:** `edit:agents`. Patching a Duplicate Documents item also needs `read:documents`.</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.inbox.patch(
        inboxItemId: "custom-item-1",
        request: .init(
            status: .open,
            metadata: [
                "key": "value"
            ]
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxItemId:** `String` — The ID of the inbox item to patch
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.InboxItemPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inbox.<a href="/Sources/Resources/Inbox/InboxClient.swift">applyTags</a>(inboxItemId: String, request: Requests.InboxItemApplyTagsRequest, requestOptions: RequestOptions?) -> InboxItem</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update inbox item tag fields. All tags provided will overwrite the existing tags on the inbox item.

<Note>**Required permission:** `edit:agents`. Updating tags on a Missing Knowledge or Duplicate Documents item also needs `read:agents`, and on a Duplicate Documents item `read:documents` too.</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.inbox.applyTags(
        inboxItemId: "custom-item-1",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxItemId:** `String` — The ID of the inbox item to add tags to.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.InboxItemApplyTagsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inbox.<a href="/Sources/Resources/Inbox/InboxClient.swift">get</a>(inboxItemId: String, appId: String, requestOptions: RequestOptions?) -> InboxItem</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieve details of a specific inbox item by its ID.

<Note>**Required permission:** `read:agents`. Getting a Duplicate Documents item also needs `read:documents`.</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.inbox.get(
        inboxItemId: "inboxItemId",
        appId: "appId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxItemId:** `String` — The ID of the inbox item to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String` — The App ID of the inbox item to retrieve
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inbox.<a href="/Sources/Resources/Inbox/InboxClient.swift">getFix</a>(inboxItemFixId: String, appId: String, requestOptions: RequestOptions?) -> InboxItemFix</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieve a suggested fix. Includes document information if the fix is a Missing Knowledge suggestion.

<Note>**Required permission:** `read:agents`. Getting a Duplicate Documents fix also needs `read:documents`.</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.inbox.getFix(
        inboxItemFixId: "inboxItemFixId",
        appId: "appId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxItemFixId:** `String` — Unique identifier for the inbox fix.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String` — The App ID of the inbox item fix to retrieve
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inbox.<a href="/Sources/Resources/Inbox/InboxClient.swift">applyFixes</a>(inboxItemId: String, request: ApplyFixesRequest, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Apply a list of fixes belonging to an inbox item.

<Note>**Required permission:** `edit:agents`. Applying fixes also needs `read:agents`. A Missing Knowledge fix also needs `create:documents`, and a Duplicate Documents fix also needs `read:documents`, `edit:documents` and `create:documents`.</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.inbox.applyFixes(
        inboxItemId: "inboxItemId",
        request: ApplyFixesRequest(
            appId: "appId",
            fixReferenceIds: [
                "fixReferenceIds",
                "fixReferenceIds"
            ]
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxItemId:** `String` — Unique identifier for the inbox item.
    
</dd>
</dl>

<dl>
<dd>

**request:** `ApplyFixesRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inbox.<a href="/Sources/Resources/Inbox/InboxClient.swift">ignore</a>(inboxItemId: String, appId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Ignore a specific inbox item by its ID.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.inbox.ignore(
        inboxItemId: "inboxItemId",
        appId: "appId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxItemId:** `String` — Unique identifier for the inbox item.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String` — The App ID of the inbox item fix to ignore
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Integrations
<details><summary><code>client.integrations.<a href="/Sources/Resources/Integrations/IntegrationsClient.swift">update</a>(organizationId: String, integrationId: String, request: UpdateIntegrationRequest, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update an integration.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.integrations.update(
        organizationId: "organizationId",
        integrationId: "integrationId",
        request: UpdateIntegrationRequest(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**integrationId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `UpdateIntegrationRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## IntelligentFields
<details><summary><code>client.intelligentFields.<a href="/Sources/Resources/IntelligentFields/IntelligentFieldsClient.swift">createOrUpdate</a>(request: IntelligentFieldRequest, requestOptions: RequestOptions?) -> IntelligentFieldResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a new intelligent field, or replace it if one already exists with the same
`fieldId.referenceId`. Intelligent fields hold LLM-generated values computed for
entities such as conversations.

To list an agent's fields, or read one, use the capabilities `searchCapabilities` and
`getCapability` endpoints with capability type `INTELLIGENT_FIELD`.

New fields are created with `status: INACTIVE` and are not evaluated until activated
with the patch endpoint. A new field created in a `variantId` starts `ACTIVE` instead,
since it is evaluated only once that variant is published and given traffic; it starts
`INACTIVE` while the agent is at its limit of active fields. `definition` is limited
to 5,000 characters.

A replace must keep the field's `validationType`, or it is rejected with reason
`INTELLIGENT_FIELD_TYPE_CHANGED`; one that names a `variantId` keeps the type as that
variant has it. To use a different type, create a new field. A deleted field may be
recreated with any type (for a variant write, one deleted in that variant), but the
values it computed before the delete keep their old type and drop out of analytics for
the new one. A replace may change the field's `name`.

The response is the saved field. Report its `fieldId` to whoever asked for the field: a
charter precondition, a patch, or a later read names the field by that ID.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.intelligentFields.createOrUpdate(request: IntelligentFieldRequest(
        entityType: .conversation,
        validationType: .string,
        definition: "The priority of the conversation based on the urgency and importance; draw from the content / messages in the conversation; must be one of HIGH, MEDIUM, or LOW.",
        enumOptions: [
            EnumOption(
                value: "HIGH",
                label: "High Priority",
                description: "The customer is blocked or reports an outage."
            ),
            EnumOption(
                value: "MEDIUM",
                label: "Medium Priority"
            ),
            EnumOption(
                value: "LOW",
                label: "Low Priority"
            )
        ],
        name: "Ticket Priority",
        description: "The priority of the conversation based on urgency",
        fieldId: EntityIdBase(
            referenceId: "ticket-priority"
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `IntelligentFieldRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.intelligentFields.<a href="/Sources/Resources/IntelligentFields/IntelligentFieldsClient.swift">get</a>(fieldReferenceId: String, appId: String?, variantReferenceId: String?, variantAppId: String?, requestOptions: RequestOptions?) -> IntelligentFieldDetailResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated. Use `GET /v1/capabilities/INTELLIGENT_FIELD/{referenceId}`, which reads any
kind of capability the same way. It does not carry `referencingCharters`; search
charters to find the ones that reference a capability.

Get an intelligent field by its supplied ID

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.intelligentFields.get(fieldReferenceId: "ticket-priority")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**fieldReferenceId:** `String` — The reference ID of the intelligent field to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the intelligent field to get. If not provided the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**variantReferenceId:** `String?` 

The agent variant reference ID to resolve the intelligent field's version through.
Required on an agent with versioned intelligent fields; a request that omits it there
is rejected with reason `VARIANT_REQUIRED`. Otherwise, if omitted, the agent's only
variant is used, as its snapshot has it. When a variant is named, its staged edits
are included: a field with a staged edit is returned at that edit, a field created in
the variant is returned, and a field deleted in the variant, whether the delete is
staged or already in its snapshot, returns 404.
    
</dd>
</dl>

<dl>
<dd>

**variantAppId:** `String?` — The App ID of the agent variant reference. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.intelligentFields.<a href="/Sources/Resources/IntelligentFields/IntelligentFieldsClient.swift">patch</a>(fieldReferenceId: String, request: Requests.IntelligentFieldPatchRequest, requestOptions: RequestOptions?) -> IntelligentFieldResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update the mutable properties of an intelligent field. Only the properties present in
the request body are changed.

This is also how a field is activated and deactivated: set `status` to `ACTIVE` to
start evaluating it, or `INACTIVE` to stop. `name`, `entityType`, and `validationType`
cannot be changed after creation.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.intelligentFields.patch(
        fieldReferenceId: "ticket-priority",
        request: .init(definition: "The priority of the conversation based on the urgency and importance; draw from the content / messages in the conversation; must be one of HIGH, MEDIUM, or LOW.")
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**fieldReferenceId:** `String` — The reference ID of the intelligent field to patch.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.IntelligentFieldPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.intelligentFields.<a href="/Sources/Resources/IntelligentFields/IntelligentFieldsClient.swift">delete</a>(fieldReferenceId: String, appId: String?, variantReferenceId: String?, variantAppId: String?, requestOptions: RequestOptions?) -> IntelligentFieldResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated. Use `DELETE /v1/capabilities/INTELLIGENT_FIELD/{referenceId}`, which
deletes any kind of capability the same way. That endpoint returns no body.

Soft delete an intelligent field. Only INACTIVE fields can be deleted.

Deleted fields are excluded from search results, and getting one by ID returns 404.
Creating a field with the same referenceId as a deleted field reclaims it: the field keeps
its identity and entityType, every other setting comes from the request, and it gets the
status a new field gets.

Deleted fields cannot be modified.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.intelligentFields.delete(fieldReferenceId: "ticket-priority")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**fieldReferenceId:** `String` — The reference ID of the intelligent field to delete.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the intelligent field to delete. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**variantReferenceId:** `String?` — The agent variant to stage the delete in, by reference ID. Required on an agent with versioned intelligent fields; a delete that omits it there is rejected with reason `VARIANT_REQUIRED`.
    
</dd>
</dl>

<dl>
<dd>

**variantAppId:** `String?` — The App ID of the agent variant reference for the intelligent field to delete. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.intelligentFields.<a href="/Sources/Resources/IntelligentFields/IntelligentFieldsClient.swift">searchValues</a>(request: IntelligentFieldValueSearchRequest, requestOptions: RequestOptions?) -> IntelligentFieldValueSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search the values that have been computed for intelligent fields, across entities.
Supports filtering by properties of the field, by target entity, and by when the
value was computed.

Values only exist for fields that were ACTIVE when the entity was evaluated, so a
newly activated field returns nothing until evaluation has run.

A field can be evaluated again as a conversation goes on, and every successful evaluation is
returned here, not only the latest. A conversation's `analysis.intelligentFieldValues` shows only the latest
value for each field; use `createdAfter` and `createdBefore` to see how it changed.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.intelligentFields.searchValues(request: IntelligentFieldValueSearchRequest(
        page: 0,
        size: 20,
        sortDesc: true,
        fieldFilter: IntelligentFieldValueFieldFilter(
            fieldIds: [
                EntityId(
                    type: .intelligentField,
                    appId: "zendesk",
                    referenceId: "ticket-priority",
                    organizationId: "acme",
                    agentId: "support"
                )
            ]
        ),
        entityFilter: IntelligentFieldValueEntityFilter(
            entityIds: [
                EntityId(
                    type: .conversation,
                    appId: "zendesk",
                    referenceId: "conv-123",
                    organizationId: "acme",
                    agentId: "support"
                )
            ]
        ),
        sort: .createdAt
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `IntelligentFieldValueSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Knowledge
<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">searchKnowledgeBases</a>(request: KnowledgeBaseSearchRequest, requestOptions: RequestOptions?) -> KnowledgeBasesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search knowledge bases

Pagination is limited to the first 10,000 matching knowledge bases: `(page + 1) * size` must
not exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to
reach later results.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.searchKnowledgeBases(request: KnowledgeBaseSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `KnowledgeBaseSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">createOrUpdateKnowledgeBase</a>(request: KnowledgeBaseRequest, requestOptions: RequestOptions?) -> KnowledgeBaseResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a knowledge base or create it if it doesn't exist.

Every knowledge base this endpoint creates has type `API`. The request has no type field.

Creating a knowledge base also opens its first version. To load it, add documents with
`createKnowledgeDocument` and then call `finalizeKnowledgeBaseVersion`. Do not call
`createKnowledgeBaseVersion` right after creating the knowledge base: it fails that first
version and opens a second one. Updating an existing knowledge base does not open a version.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.createOrUpdateKnowledgeBase(request: KnowledgeBaseRequest(
        name: "Help center",
        knowledgeBaseId: EntityIdBase(
            referenceId: "help-center"
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `KnowledgeBaseRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">getKnowledgeBase</a>(knowledgeBaseReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> KnowledgeBaseResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an existing knowledge base by its supplied ID

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.getKnowledgeBase(knowledgeBaseReferenceId: "help-center")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the knowledge base to get. If not provided the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">refreshKnowledgeBase</a>(knowledgeBaseReferenceId: String, request: KnowledgeBaseRefreshRequest, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Request that a knowledge base refresh itself.

Knowledge bases refresh on a schedule determined by the `refreshFrequency` field.
They can also be refreshed on demand by calling this endpoint.

If the latest version of the knowledge base is still pending or in progress, the request
fails with a 409 Conflict. Wait for that version to finish, or cancel it first.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.refreshKnowledgeBase(
        knowledgeBaseReferenceId: "help-center",
        request: KnowledgeBaseRefreshRequest(
            appId: "readme"
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base to refresh. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**request:** `KnowledgeBaseRefreshRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">cancelKnowledgeBaseVersion</a>(knowledgeBaseReferenceId: String, request: CancelKnowledgeBaseVersionRequest, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Cancel an in-progress knowledge base version.

If the knowledge base has a version that is currently being ingested, this cancels the
ingestion workflow and sets the version status to CANCELED.

An app still refreshing that version finds out on its next write to it: adding or
removing a document on a canceled version is rejected rather than succeeding.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.cancelKnowledgeBaseVersion(
        knowledgeBaseReferenceId: "knowledgeBaseReferenceId",
        request: CancelKnowledgeBaseVersionRequest(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base to cancel ingestion for. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**request:** `CancelKnowledgeBaseVersionRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">rollbackKnowledgeBaseVersion</a>(knowledgeBaseReferenceId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Rolls the knowledge base back to its previous published version.

<Warning>This endpoint is in development and is not supported on every agent yet. Where it
isn't, it returns 404. It also returns 404 when the knowledge base has no earlier published
version to roll back to.</Warning>

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.rollbackKnowledgeBaseVersion(knowledgeBaseReferenceId: "knowledgeBaseReferenceId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base to roll back. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">patchKnowledgeBase</a>(knowledgeBaseReferenceId: String, request: Requests.KnowledgeBasePatchRequest, requestOptions: RequestOptions?) -> KnowledgeBaseResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update mutable knowledge base fields

The `appId` field can be provided to update a knowledge base owned by a different app.
All other fields will overwrite the existing value on the knowledge base only if provided.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.patchKnowledgeBase(
        knowledgeBaseReferenceId: "help-center",
        request: .init(
            name: "Updated Help Center",
            segmentId: .value(EntityId(
                type: .segment,
                appId: "readme",
                referenceId: "premium-users",
                organizationId: "acme",
                agentId: "support"
            ))
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base to patch.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.KnowledgeBasePatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">createKnowledgeBaseVersion</a>(knowledgeBaseReferenceId: String, request: KnowledgeBaseVersionRequest, requestOptions: RequestOptions?) -> KnowledgeBaseVersion</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a new knowledge base version.
The knowledge base is looked up under the calling app, so these calls can't reach a knowledge base another app created.

If an existing version is in progress, then that version will be finalized in an error state.

A new knowledge base already has an open first version from `createOrUpdateKnowledgeBase`.
Add the first documents to that version and finalize it. Call this endpoint for later
refreshes. Calling it right after creating the knowledge base leaves the first version `FAILED`.

If another version create for the same knowledge base is still in progress, this request may
return 503 with a `Retry-After` header. Nothing is changed in that case, so it is safe to retry.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.createKnowledgeBaseVersion(
        knowledgeBaseReferenceId: "help-center",
        request: KnowledgeBaseVersionRequest(
            type: .full
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base to create a version for. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**request:** `KnowledgeBaseVersionRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">finalizeKnowledgeBaseVersion</a>(knowledgeBaseReferenceId: String, request: FinalizeKnowledgeBaseVersionRequest, requestOptions: RequestOptions?) -> KnowledgeBaseVersion</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Finalize the latest knowledge base version. Required to indicate the version is complete. Will throw an exception if the latest version is not in progress.
The knowledge base is looked up under the calling app, so these calls can't reach a knowledge base another app created.

A `FULL` version starts empty and replaces the live documents. Finalizing a `FULL` version
with status `SUCCEEDED` (the default when `status` is omitted) succeeds even if no
documents were added to it, and once it is processed the knowledge base has no documents.
A `PARTIAL` version starts from the live version's documents, so finalizing it keeps the
documents it didn't change.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.finalizeKnowledgeBaseVersion(
        knowledgeBaseReferenceId: "help-center",
        request: FinalizeKnowledgeBaseVersionRequest(
            versionId: EntityIdWithoutAgent(
                type: .knowledgeBaseVersion,
                appId: "maven",
                referenceId: "versionId"
            ),
            status: .succeeded
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base to finalize a version for. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**request:** `FinalizeKnowledgeBaseVersionRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">updateKnowledgeBaseVersionProgress</a>(knowledgeBaseReferenceId: String, request: KnowledgeBaseVersionProgressRequest, requestOptions: RequestOptions?) -> KnowledgeBaseVersion</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Report refresh progress for an in-progress knowledge base version.

Progress is advisory and shown to users while a refresh runs. Each call replaces the
version's entire progress state - no history is kept, only the most recent value is
retained. Will throw an exception if the target version is not in progress.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.updateKnowledgeBaseVersionProgress(
        knowledgeBaseReferenceId: "help-center",
        request: KnowledgeBaseVersionProgressRequest(
            versionId: EntityIdWithoutAgent(
                type: .knowledgeBaseVersion,
                appId: "maven",
                referenceId: "versionId"
            ),
            progress: KnowledgeBaseVersionProgress(
                message: "Fetching articles from the help center",
                completedCount: 120,
                totalCount: 500
            )
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base to report progress for. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**request:** `KnowledgeBaseVersionProgressRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">listKnowledgeBaseVersions</a>(knowledgeBaseReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> KnowledgeBaseVersionsListResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List all active versions for a knowledge base. Returns the most recent versions first.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.listKnowledgeBaseVersions(knowledgeBaseReferenceId: "knowledgeBaseReferenceId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base to list versions for. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the knowledge base. If not provided the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">searchKnowledgeDocuments</a>(request: KnowledgeDocumentSearchRequest, requestOptions: RequestOptions?) -> KnowledgeDocumentsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search knowledge documents

Pagination is limited to the first 10,000 matching knowledge documents: `(page + 1) * size`
must not exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter
to reach later results.

<Note>**Required permission:** `read:documents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.searchKnowledgeDocuments(request: KnowledgeDocumentSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `KnowledgeDocumentSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">createKnowledgeDocument</a>(knowledgeBaseReferenceId: String, request: KnowledgeDocumentRequest, requestOptions: RequestOptions?) -> KnowledgeDocumentResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create or update a knowledge document. Requires an existing knowledge base with an in progress version.
Will throw an exception if the latest version is not in progress.
The knowledge base is looked up under the calling app, so these calls can't reach a knowledge base another app created.

<Tip>
This API maintains document version history. If for the same reference ID none of the `title`, `text`, `sourceUrl`, `metadata` fields
have changed, a new document version will not be created. The existing version will be reused.
</Tip>

<Note>**Required permission:** `create:documents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.createKnowledgeDocument(
        knowledgeBaseReferenceId: "help-center",
        request: KnowledgeDocumentRequest(
            knowledgeDocumentId: EntityIdBase(
                referenceId: "getting-started"
            ),
            versionId: EntityIdWithoutAgent(
                type: .knowledgeBaseVersion,
                appId: "maven",
                referenceId: "versionId"
            ),
            contentType: .markdown,
            title: "Getting started",
            content: "## Getting started\nThis is a getting started guide for the help center.",
            metadata: [
                "category": KnowledgeDocumentMetadataValue.string(
                    "getting-started"
                )
            ]
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base to create a document for. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**request:** `KnowledgeDocumentRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">deleteKnowledgeDocument</a>(knowledgeBaseReferenceId: String, knowledgeDocumentReferenceId: String, request: KnowledgeDeleteRequest, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete knowledge document from a specific version.
Requires an existing knowledge base with an in progress version of type PARTIAL. Will throw an exception if the version is not in progress.
The knowledge base is looked up under the calling app, so these calls can't reach a knowledge base another app created.

<Note>**Required permission:** `delete:documents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.deleteKnowledgeDocument(
        knowledgeBaseReferenceId: "help-center",
        knowledgeDocumentReferenceId: "getting-started",
        request: KnowledgeDeleteRequest(
            versionId: EntityIdWithoutAgent(
                type: .knowledgeBaseVersion,
                appId: "maven",
                referenceId: "versionId"
            )
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base that contains the document to delete. All other entity ID fields are inferred from the request
    
</dd>
</dl>

<dl>
<dd>

**knowledgeDocumentReferenceId:** `String` — The reference ID of the knowledge document to delete. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**request:** `KnowledgeDeleteRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">getKnowledgeDocument</a>(knowledgeBaseVersionReferenceId: String, knowledgeDocumentReferenceId: String, knowledgeBaseVersionAppId: String, requestOptions: RequestOptions?) -> KnowledgeDocumentResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a knowledge document by its supplied version and document IDs. Response includes document content in markdown format.

The path takes the reference ID of a knowledge base version, not of the knowledge base.
`searchKnowledgeDocuments` returns it as `knowledgeBaseVersionId.referenceId` when the
document has one.

<Note>**Required permission:** `read:documents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.getKnowledgeDocument(
        knowledgeBaseVersionReferenceId: "knowledgeBaseVersionReferenceId",
        knowledgeDocumentReferenceId: "knowledgeDocumentReferenceId",
        knowledgeBaseVersionAppId: "knowledgeBaseVersionAppId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseVersionReferenceId:** `String` — The reference ID of the knowledge base version that contains the document. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**knowledgeDocumentReferenceId:** `String` — The reference ID of the knowledge document to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**knowledgeBaseVersionAppId:** `String` — The App ID of the knowledge base version.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.knowledge.<a href="/Sources/Resources/Knowledge/KnowledgeClient.swift">patchKnowledgeDocument</a>(knowledgeBaseReferenceId: String, knowledgeDocumentReferenceId: String, request: Requests.KnowledgeDocumentPatchRequest, requestOptions: RequestOptions?) -> KnowledgeDocumentResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update mutable knowledge document fields that can be set independently of a knowledge base version.

Unlike `getKnowledgeDocument`, the path takes the knowledge base's reference ID, not a
version's. The document is looked up in the knowledge base's live version, so a document
that is only in a version still in progress is not found.

For any changes in document content see the `createKnowledgeBaseVersion` and `createKnowledgeDocument` endpoints.

The `knowledgeBaseAppId` field can be provided to update a knowledge document in a knowledge base owned by a different app.
All other fields will overwrite the existing value on the knowledge document only if provided.

<Note>**Required permission:** `edit:documents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.knowledge.patchKnowledgeDocument(
        knowledgeBaseReferenceId: "help-center",
        knowledgeDocumentReferenceId: "how-it-works",
        request: .init(llmInclusionStatus: .always)
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**knowledgeBaseReferenceId:** `String` — The reference ID of the knowledge base to patch.
    
</dd>
</dl>

<dl>
<dd>

**knowledgeDocumentReferenceId:** `String` — The reference ID of the knowledge document to patch.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.KnowledgeDocumentPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Magi
<details><summary><code>client.magi.<a href="/Sources/Resources/Magi/MagiClient.swift">askMagiStream</a>(conversationId: String, request: AskMagiRequest, requestOptions: RequestOptions?) -> JSONValue</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Like Ask Magi, but sends the answer as it is written, as a stream of events in the same
format as Ask a question with streaming response. Concatenate the `text` events to form the
answer; `metadata` and `action` events replace any earlier one.

The stream begins with a `start` event naming the answer's message ID and finishes with an
`end` event. If the stream could not be relayed to the end, that `end` event carries an
`error`: a `status` of 504 when Magi ran out of time, or 502 when it stopped answering. A
stream that closes without an `end` event was cut off. An error before the stream begins is
returned as an ordinary HTTP error response, as for Ask Magi.

The request is the same as for Ask Magi, except that it does not take an
`actionFormSubmission`: submit a form through Ask Magi. Call it with an access token issued
to a signed-in person, as for Ask Magi. Closing the connection stops the answer.

<Note>**Required permission:** `ask:magi`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.magi.askMagiStream(
        conversationId: "conversationId",
        request: AskMagiRequest(
            conversationMessageId: EntityIdBase(
                referenceId: "x"
            )
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversationId:** `String` — An ID you choose for this thread with Magi. Use a new ID to start a thread, or reuse one to ask a follow-up.
    
</dd>
</dl>

<dl>
<dd>

**request:** `AskMagiRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Organizations
<details><summary><code>client.organizations.<a href="/Sources/Resources/Organizations/OrganizationsClient.swift">search</a>(request: OrganizationsSearchRequest, requestOptions: RequestOptions?) -> OrganizationsSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search for organizations across Maven, sorted by organization ID, ascending unless
`sortDesc` is true. An organization is returned whether or not it has agents.
A page holds at most 1000 organizations.

Only Maven staff hold this permission.

<Note>**Required permission:** `read:all-organizations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.organizations.search(request: OrganizationsSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `OrganizationsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/Sources/Resources/Organizations/OrganizationsClient.swift">create</a>(organizationReferenceId: String, request: CreateOrganizationRequest, requestOptions: RequestOptions?) -> Organization</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a new organization.

Only Maven staff hold this permission.

<Note>**Required permission:** `create:organization`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.organizations.create(
        organizationReferenceId: "organizationReferenceId",
        request: CreateOrganizationRequest(
            name: "name",
            defaultLanguage: "defaultLanguage"
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationReferenceId:** `String` — The reference ID of the organization.
    
</dd>
</dl>

<dl>
<dd>

**request:** `CreateOrganizationRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/Sources/Resources/Organizations/OrganizationsClient.swift">get</a>(organizationReferenceId: String, requestOptions: RequestOptions?) -> Organization</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an organization by ID

<Note>**Required permission:** `read:organization`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.organizations.get(organizationReferenceId: "organizationReferenceId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationReferenceId:** `String` — The reference ID of the organization.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/Sources/Resources/Organizations/OrganizationsClient.swift">patch</a>(organizationReferenceId: String, request: OrganizationPatchRequest, requestOptions: RequestOptions?) -> Organization</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update mutable organization fields.
All fields will overwrite the existing value on the organization only if provided.

<Note>**Required permission:** `edit:organization`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.organizations.patch(
        organizationReferenceId: "organizationReferenceId",
        request: OrganizationPatchRequest(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationReferenceId:** `String` — The reference ID of the organization.
    
</dd>
</dl>

<dl>
<dd>

**request:** `OrganizationPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/Sources/Resources/Organizations/OrganizationsClient.swift">delete</a>(organizationReferenceId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete an organization.

<Note>**Required permission:** `delete:organization`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.organizations.delete(organizationReferenceId: "organizationReferenceId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organizationReferenceId:** `String` — The reference ID of the organization.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/Sources/Resources/Organizations/OrganizationsClient.swift">getConversationTable</a>(request: ConversationTableRequest, requestOptions: RequestOptions?) -> ConversationTableResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves structured conversation data across all organizations, formatted as a table, 
allowing users to group, filter, and define specific metrics to display as columns.

Only Maven staff hold this permission.

<Note>**Required permission:** `read:all-organizations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.organizations.getConversationTable(request: ConversationTableRequest(
        conversationFilter: ConversationFilter(
            languages: [
                "en",
                "es"
            ]
        ),
        timeGrouping: .day,
        fieldGroupings: [
            ConversationGroupBy(
                field: .category
            )
        ],
        columnDefinitions: [
            ConversationColumnDefinition(
                header: "count",
                metric: ConversationMetric.count(
                    .init(

                    )
                )
            ),
            ConversationColumnDefinition(
                header: "avg_first_response_time",
                metric: ConversationMetric.average(
                    .init(
                        targetField: .firstResponseTime
                    )
                )
            ),
            ConversationColumnDefinition(
                header: "percentile_handle_time",
                metric: ConversationMetric.percentile(
                    .init(
                        targetField: .handleTime,
                        percentile: 25
                    )
                )
            )
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ConversationTableRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/Sources/Resources/Organizations/OrganizationsClient.swift">getConversationChart</a>(request: ConversationChartRequest, requestOptions: RequestOptions?) -> ChartResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Fetches conversation data across all organizations, visualized in a chart format. 
Supported chart types include pie chart, date histogram, and stacked bar charts.

Only Maven staff hold this permission.

<Note>**Required permission:** `read:all-organizations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.organizations.getConversationChart(request: ConversationChartRequest.pieChart(
        .init(
            conversationFilter: ConversationFilter(
                languages: [
                    "en",
                    "es"
                ]
            ),
            groupBy: ConversationGroupBy(
                field: .category
            ),
            metric: ConversationMetric.count(
                .init(

                )
            )
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ConversationChartRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Scenarios
<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">createOrUpdate</a>(request: ScenarioRequest, requestOptions: RequestOptions?) -> Scenario</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a scenario owned by the calling app, or rename it if it already exists. A scenario
is one test of an agent, and the app that owns the suite it runs in runs it. An agent can
have at most 6,500 scenarios, not counting deleted ones; creating one more returns 400.

Only the name is set here; use patch to change the description, behavior, expected
outcome, data, suites or status. A new scenario starts `INACTIVE` with none of them set
and in no suites, and renaming an existing scenario keeps everything else.

Recreating a deleted scenario creates a new scenario under the same reference ID:
`INACTIVE`, with no description, empty data, and in no suites.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.createOrUpdate(request: ScenarioRequest(
        scenarioId: EntityIdBase(
            referenceId: "refund-over-limit"
        ),
        name: "Refund over the limit"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ScenarioRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">get</a>(scenarioReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> Scenario</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a scenario by its reference ID. A deleted scenario returns 404.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.get(scenarioReferenceId: "refund-over-limit")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**scenarioReferenceId:** `String` — The reference ID of the scenario to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the scenario to get. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">patch</a>(scenarioReferenceId: String, request: Requests.ScenarioPatchRequest, requestOptions: RequestOptions?) -> Scenario</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a scenario's mutable fields. Only the fields present in the request body change. A
missing or deleted scenario returns 404.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.patch(
        scenarioReferenceId: "refund-over-limit",
        request: .init(
            description: .value("A customer asks for a refund above the self-serve limit"),
            behavior: .value("Ask for a $500 refund on order 1234, and push back once if refused."),
            expectedOutcome: .value("The agent explains that refunds over $200 need a human, and offers a handoff."),
            suiteIds: [
                EntityIdWithoutAgent(
                    type: .scenarioSuite,
                    appId: "my-test-app",
                    referenceId: "billing"
                )
            ],
            status: .active
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**scenarioReferenceId:** `String` — The reference ID of the scenario to patch.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.ScenarioPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">delete</a>(scenarioReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a scenario. Only an `INACTIVE` scenario can be deleted; set an `ACTIVE` scenario
to `INACTIVE` first.

The scenario is soft deleted: its status becomes `DELETED`, it is excluded from search
results, and getting it returns 404. Creating a scenario with the same reference ID
creates a new one.

Deleted scenarios cannot be modified.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.delete(scenarioReferenceId: "refund-over-limit")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**scenarioReferenceId:** `String` — The reference ID of the scenario to delete.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the scenario to delete. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">search</a>(request: ScenarioSearchRequest, requestOptions: RequestOptions?) -> ScenarioSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search the agent's scenarios. Deleted scenarios are never returned. Results are ordered
by the `sort` field (defaults to CreatedAt). Use `sortDesc` to control direction
(defaults to descending).

Pagination is limited to the first 10,000 matching scenarios: `(page + 1) * size` must not
exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to reach
later results.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.search(request: ScenarioSearchRequest(
        page: 0,
        size: 20
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ScenarioSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">createOrUpdateSuite</a>(request: ScenarioSuiteRequest, requestOptions: RequestOptions?) -> ScenarioSuite</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a scenario suite, or rename it if it already exists. A suite is a named group of
scenarios; a scenario joins a suite through its own `suiteIds`. An agent can have at most
40 suites, not counting deleted ones; creating one more returns 400.

The app that owns a suite runs its scenarios, so create a suite under the app that should
run it, which may not be the calling app. To have Maven run a suite's scenarios, create it
with `appId` `magi`. Creating a suite under an app the agent's allowed runners don't
include returns 400.

Only the name is set here; use patch to change the description, setup, data or status. A
new suite starts `ACTIVE` with no description, no setup and empty data, and renaming an
existing suite keeps everything else. The setup is `conversationSetup`
(`ScenarioConversationSetup`: tags, metadata, response config, charter evaluation,
`actionMocks` and `defaultActionBehavior`) and `userSetup`.

Recreating a deleted suite creates a new suite under the same reference ID: `ACTIVE`,
with no description, no setup, empty data, and no scenarios.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.createOrUpdateSuite(request: ScenarioSuiteRequest(
        suiteId: EntityIdBase(
            referenceId: "billing"
        ),
        name: "Billing"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ScenarioSuiteRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">patchSuite</a>(suiteReferenceId: String, request: Requests.ScenarioSuitePatchRequest, requestOptions: RequestOptions?) -> ScenarioSuite</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a scenario suite's mutable fields. Only the fields present in the request body
change. A missing or deleted suite returns 404.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.patchSuite(
        suiteReferenceId: "billing",
        request: .init(
            description: .value("Refunds, invoices and plan changes"),
            conversationSetup: .value(ScenarioConversationSetup(
                metadata: [
                    "plan": "enterprise"
                ]
            )),
            userSetup: .value([
                ScenarioAppUserSetup(
                    data: [
                        "name": UserData(
                            value: "Jane",
                            visibility: .visible
                        )
                    ],
                    appId: "my-test-app"
                )
            ]),
            status: .active
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**suiteReferenceId:** `String` — The reference ID of the suite to patch.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.ScenarioSuitePatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">getSuite</a>(suiteReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> ScenarioSuite</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a scenario suite by its reference ID. A deleted suite returns 404.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.getSuite(suiteReferenceId: "billing")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**suiteReferenceId:** `String` — The reference ID of the suite to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the suite to get. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">deleteSuite</a>(suiteReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a scenario suite. Only an `INACTIVE` suite can be deleted; set an `ACTIVE` suite
to `INACTIVE` first.

The suite is soft deleted: its status becomes `DELETED`, it is excluded from search
results, and getting it returns 404. Its scenarios are kept and no longer list it in
their `suiteIds`. Creating a suite with the same reference ID creates a new one.

Deleted suites cannot be modified.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.deleteSuite(suiteReferenceId: "billing")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**suiteReferenceId:** `String` — The reference ID of the suite to delete.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the suite to delete. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">searchSuites</a>(request: ScenarioSuiteSearchRequest, requestOptions: RequestOptions?) -> ScenarioSuiteSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search the agent's scenario suites. Deleted suites are never returned. Results are
ordered by the `sort` field (defaults to CreatedAt). Use `sortDesc` to control direction
(defaults to descending).

Pagination is limited to the first 10,000 matching scenario suites: `(page + 1) * size` must
not exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to
reach later results.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.searchSuites(request: ScenarioSuiteSearchRequest(
        page: 0,
        size: 20
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ScenarioSuiteSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">startRun</a>(request: ScenarioRunRequest, requestOptions: RequestOptions?) -> ScenarioRun</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Start a run of scenarios. A run has at most 6,500 results, all `PENDING` at first. Its
deadline is an hour after it starts for every 100 results, at least one hour, and results
still open then become `TIMED_OUT`.

An agent can have only a few runs open at once. Starting another returns 400 until one
completes; repeating the start of a run that already exists still returns it.

A run's conversations call each action's app as usual, unless the suite's setup mocks the
action. That app may change real systems, so mock each action that writes, or set the
suite's `defaultActionBehavior` to a `fixedResponse` (see `conversationSetup` on
patchSuite).

`targets` names suites to run in: the run gets one result per scenario and suite. A target
with no `scenarioIds` runs the suite's `ACTIVE` scenarios. A scenario named in
`scenarioIds` runs whatever its status, and must be in the target's suite. A scenario never
runs twice in the same suite in one run, however it was named. The app that owns a
result's suite runs it and reports on it with patchResult.

A run of an empty suite has no results and completes at once. A scenario deleted while the
run is open gets an `ERROR` result.

<Note>**Required permission:** `create:simulations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.startRun(request: ScenarioRunRequest(
        runId: EntityIdBase(
            referenceId: "nightly-2026-10-09"
        ),
        targets: [
            ScenarioRunTarget(
                suiteId: EntityIdWithoutAgent(
                    type: .scenarioSuite,
                    appId: "my-test-app",
                    referenceId: "billing"
                )
            )
        ],
        description: "Nightly billing run"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ScenarioRunRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">getRun</a>(runReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> ScenarioRun</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a scenario run by its reference ID, with its result counts.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.getRun(runReferenceId: "nightly-2026-10-09")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**runReferenceId:** `String` — The reference ID of the run to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the run to get. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">cancelRun</a>(runReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> ScenarioRun</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Cancel an open scenario run: it starts no more scenarios, every result still `PENDING` or
`RUNNING` gets an `ERROR` result, and the run becomes `CANCELLED`. Cancelling a run that is
already `COMPLETED` or `CANCELLED` returns it unchanged.

<Note>**Required permission:** `create:simulations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.cancelRun(runReferenceId: "nightly-2026-10-09")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**runReferenceId:** `String` — The reference ID of the run to cancel. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the run to cancel. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">searchRuns</a>(request: ScenarioRunSearchRequest, requestOptions: RequestOptions?) -> ScenarioRunSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search the agent's scenario runs. Results are ordered by the `sort` field (defaults to
CreatedAt). Use `sortDesc` to control direction (defaults to descending).

Pagination is limited to the first 10,000 matching scenario runs: `(page + 1) * size` must
not exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to
reach later results.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.searchRuns(request: ScenarioRunSearchRequest(
        page: 0,
        size: 20
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ScenarioRunSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">searchResults</a>(request: ScenarioResultSearchRequest, requestOptions: RequestOptions?) -> ScenarioResultSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search the agent's scenario results: the results of a run, or the history of a
scenario across runs. Results are ordered by the `sort` field (defaults to CreatedAt). Use
`sortDesc` to control direction (defaults to descending).

Pagination is limited to the first 10,000 matching scenario results: `(page + 1) * size`
must not exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter
to reach later results.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.searchResults(request: ScenarioResultSearchRequest(
        page: 0,
        size: 20,
        filter: ScenarioResultSearchFilter(
            runIds: [
                EntityIdWithoutAgent(
                    type: .scenarioRun,
                    appId: "my-test-app",
                    referenceId: "nightly-2026-10-09"
                )
            ]
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ScenarioResultSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">getResult</a>(resultId: String, requestOptions: RequestOptions?) -> ScenarioResult</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get one scenario result by its ID. An app that runs scenarios gets the result it was sent,
then reads its run, scenario and variant from it.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.getResult(resultId: "sre_123")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**resultId:** `String` — The `referenceId` of the result's `scenarioResultId`.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scenarios.<a href="/Sources/Resources/Scenarios/ScenariosClient.swift">patchResult</a>(resultId: String, request: Requests.ScenarioResultPatchRequest, requestOptions: RequestOptions?) -> ScenarioResult</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Report how a scenario is going or how it ended. An app that runs a scenario sets its
result `RUNNING` when it starts, with the `conversationIds` it runs the scenario in. When it
ends, the app sets `PASSED`, `FAILED` or `ERROR` with the `reason`. `PENDING` and
`TIMED_OUT` are set only by Maven.

Only the app that owns the result's suite can report on it, and others get a 403. Maven
runs the results in an `agent-designer` suite, and an older result may be in no suite, so
no app can report on either.

A result that already has an outcome, such as one that timed out or whose run was
cancelled, is returned unchanged, so a repeated report is harmless.

<Note>**Required permission:** `create:simulations`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scenarios.patchResult(
        resultId: "sre_123",
        request: .init(
            status: .passed,
            conversationIds: [
                EntityIdBase(
                    referenceId: "conversation-123"
                )
            ],
            reason: "The agent explained the $200 limit and offered a handoff."
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**resultId:** `String` — The `referenceId` of the result's `scenarioResultId`.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.ScenarioResultPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ScimProvisioning
<details><summary><code>client.scimProvisioning.<a href="/Sources/Resources/ScimProvisioning/ScimProvisioningClient.swift">get</a>(requestOptions: RequestOptions?) -> ScimProvisioning</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the organization's SCIM provisioning. The response includes the SCIM endpoint, its connection if
one is set up, and which directory groups give which role. It also includes the email domains the
organization's SSO verified.

<Note>**Required permission:** `edit:members`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scimProvisioning.get()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scimProvisioning.<a href="/Sources/Resources/ScimProvisioning/ScimProvisioningClient.swift">create</a>(requestOptions: RequestOptions?) -> ScimProvisioningCredentials</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Set up the organization's SCIM connection. The response holds its token, which is not returned again:
give it to the identity provider now. The token lasts a year; replace it before then with
`rotateToken`.

Answers 409 when the organization already has a connection, while an earlier one is still being turned off,
or until the organization's SSO has verified a domain.

<Note>**Required permission:** `edit:members`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scimProvisioning.create()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scimProvisioning.<a href="/Sources/Resources/ScimProvisioning/ScimProvisioningClient.swift">rotateToken</a>(requestOptions: RequestOptions?) -> ScimProvisioningCredentials</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Issue a new token for the organization's SCIM connection. Every earlier token stops working at once,
so the identity provider must be given the new one. The new token lasts a year.

Answers 404 when the organization has no connection, and 409 while its connection is still being turned
off.

<Note>**Required permission:** `edit:members`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scimProvisioning.rotateToken()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scimProvisioning.<a href="/Sources/Resources/ScimProvisioning/ScimProvisioningClient.swift">delete</a>(requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Turn off the organization's SCIM provisioning. Removals from the directory that have not been applied
yet are applied first. Then the identity provider's token stops working, and members it provisioned stay,
with the roles they have, and are managed through `members` from then on. A person it assigned who has not
signed in yet does not join, and role changes not yet applied are dropped. Everyone the directory
provisioned is signed out, you too if it provisioned you. The group roles are kept, and apply again if
SCIM provisioning is set up again.

Answers 409 when some removals from the directory cannot be applied yet, such as one held for the
organization's last `OWNER` or `ADMIN`; SCIM provisioning stays on. Try again shortly, or once someone
else is an `OWNER` or `ADMIN`. Answers 503 while turning off is still finishing; call again to carry it on.
Answers 404 when the organization has no connection.

<Note>**Required permission:** `edit:members`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scimProvisioning.delete()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.scimProvisioning.<a href="/Sources/Resources/ScimProvisioning/ScimProvisioningClient.swift">setGroupRoles</a>(request: ScimGroupRoles, requestOptions: RequestOptions?) -> ScimGroupRoles</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Replace which directory groups give which role. A group is named by its display name in the directory,
compared without regard to case, so the mapping follows the name, not the group: renaming a group in the
directory takes its role away, and a group renamed to a mapped name gets that role. Every provisioned
member's role follows shortly after; a member in no mapped group becomes `READER`.

`groupRoles` holds every mapping, at most 100. A group may appear once, ignoring case. `groupName` is
trimmed and must be 1 to 256 characters. Answers 400 otherwise.

<Note>**Required permission:** `edit:members`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.scimProvisioning.setGroupRoles(request: ScimGroupRoles(
        groupRoles: [
            ScimGroupRole(
                groupName: "groupName",
                role: .owner
            ),
            ScimGroupRole(
                groupName: "groupName",
                role: .owner
            )
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `ScimGroupRoles` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Segments
<details><summary><code>client.segments.<a href="/Sources/Resources/Segments/SegmentsClient.swift">search</a>(request: SegmentsSearchRequest, requestOptions: RequestOptions?) -> SegmentsSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search segments.

Pagination is limited to the first 10,000 matching segments: `(page + 1) * size` must not
exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to reach
later results.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.segments.search(request: SegmentsSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `SegmentsSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.segments.<a href="/Sources/Resources/Segments/SegmentsClient.swift">createOrUpdate</a>(request: SegmentRequest, requestOptions: RequestOptions?) -> SegmentResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a segment or create it if it doesn't exist.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.segments.createOrUpdate(request: SegmentRequest(
        name: "Admin users",
        segmentId: EntityIdBase(
            referenceId: "admin-users"
        ),
        precondition: Precondition.group(
            .init(
                operator: .and,
                preconditions: [
                    Precondition.user(
                        .init(
                            key: "userKey"
                        )
                    ),
                    Precondition.user(
                        .init(
                            key: "userKey2"
                        )
                    )
                ]
            )
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `SegmentRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.segments.<a href="/Sources/Resources/Segments/SegmentsClient.swift">get</a>(segmentReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> SegmentResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a segment by its supplied ID

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.segments.get(segmentReferenceId: "admin-users")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**segmentReferenceId:** `String` — The reference ID of the segment to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the segment to get. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.segments.<a href="/Sources/Resources/Segments/SegmentsClient.swift">patch</a>(segmentReferenceId: String, request: SegmentPatchRequest, requestOptions: RequestOptions?) -> SegmentResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update mutable segment fields

The `appId` field can be provided to update a segment owned by a different app.
All other fields will overwrite the existing value on the segment only if provided.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.segments.patch(
        segmentReferenceId: "segmentReferenceId",
        request: SegmentPatchRequest(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**segmentReferenceId:** `String` — The reference ID of the segment to update. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**request:** `SegmentPatchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.segments.<a href="/Sources/Resources/Segments/SegmentsClient.swift">delete</a>(segmentReferenceId: String, appId: String?, requestOptions: RequestOptions?) -> SegmentResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Soft delete a segment. Only INACTIVE segments can be deleted.

Deleted segments are excluded from search results but can still be retrieved by ID for archival purposes. Creating a segment with the same referenceId as a deleted segment reclaims it: the segment keeps its identity, and every other setting comes from the request.

Deleted segments cannot be modified.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.segments.delete(segmentReferenceId: "segmentReferenceId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**segmentReferenceId:** `String` — The reference ID of the segment to delete. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the segment to delete. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Translations
<details><summary><code>client.translations.<a href="/Sources/Resources/Translations/TranslationsClient.swift">translate</a>(request: TranslationRequest, requestOptions: RequestOptions?) -> TranslationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Translate text from one language to another

<Note>**Required permission:** `ask:agent`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.translations.translate(request: TranslationRequest(
        text: "Hello world",
        targetLanguage: "es"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `TranslationRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Triggers
<details><summary><code>client.triggers.<a href="/Sources/Resources/Triggers/TriggersClient.swift">search</a>(request: EventTriggersSearchRequest, requestOptions: RequestOptions?) -> EventTriggersSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated. Use `POST /v1/capabilities/search`, which searches every kind of capability
at once. It returns the fields every capability shares rather than the whole Event
Trigger; fetch one by its kind and reference ID for the rest.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.triggers.search(request: EventTriggersSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `EventTriggersSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.triggers.<a href="/Sources/Resources/Triggers/TriggersClient.swift">createOrUpdate</a>(request: EventTriggerRequest, requestOptions: RequestOptions?) -> EventTriggerResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update an event trigger or create it if it doesn't exist.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.triggers.createOrUpdate(request: EventTriggerRequest(
        type: .conversationCreated,
        description: "Stores conversation data in Snowflake",
        triggerId: EntityIdBase(
            referenceId: "store-in-snowflake"
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `EventTriggerRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.triggers.<a href="/Sources/Resources/Triggers/TriggersClient.swift">get</a>(triggerReferenceId: String, requestOptions: RequestOptions?) -> EventTriggerResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated. Use `GET /v1/capabilities/TRIGGER/{referenceId}`, which returns this same
object for a trigger and the equivalent for every other kind of capability.

Get an event trigger by its supplied ID

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.triggers.get(triggerReferenceId: "store-in-snowflake")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**triggerReferenceId:** `String` — The reference ID of the event trigger to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.triggers.<a href="/Sources/Resources/Triggers/TriggersClient.swift">delete</a>(triggerReferenceId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated. Use `DELETE /v1/capabilities/TRIGGER/{referenceId}`, which deletes any kind
of capability the same way.

Delete an event trigger

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.triggers.delete(triggerReferenceId: "store-in-snowflake")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**triggerReferenceId:** `String` — The reference ID of the event trigger to delete. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.triggers.<a href="/Sources/Resources/Triggers/TriggersClient.swift">partialUpdate</a>(triggerReferenceId: String, appId: String?, request: Requests.PartialUpdateRequest, requestOptions: RequestOptions?) -> EventTriggerResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates an event trigger. `type`, `enabled`, `condition`, `schedule`, `wait` and
`rateLimit` are the editable fields. To change its name or description, use the
capabilities PATCH.

Only an `EVENT_CREATED` trigger can have a `condition`, `schedule`, `wait` or `rateLimit`.
To change `type` to anything else, set each of those that the trigger has to null in the
same request. Otherwise the request fails with a 400.

While timing is not available for the agent, setting `schedule`, `wait` or `rateLimit`
answers 400. Clearing one with an explicit null still succeeds; a trigger whose
`timingActive` is false is delivered again once none of the three is left.

`PATCH /v1/capabilities/TRIGGER/{referenceId}` with a `status` also turns a trigger on and
off, the same way it publishes and unpublishes any kind of capability.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.triggers.partialUpdate(
        triggerReferenceId: "triggerReferenceId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**triggerReferenceId:** `String` — The reference ID of the event trigger to update. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the trigger to update. If not provided, the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PartialUpdateRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Users
<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">search</a>(request: AgentUserSearchRequest, requestOptions: RequestOptions?) -> AgentUserSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search across all agent users on an agent.

Agent users are a merged view of the users created by individual apps.

Pagination is limited to the first 10,000 matching agent users: `(page + 1) * size` must not
exceed 10,000, and a request beyond that is rejected with a 400. Narrow the filter to reach
later results.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.users.search(request: AgentUserSearchRequest(

    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `AgentUserSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">getAgentUser</a>(agentUserId: String, requestOptions: RequestOptions?) -> AgentUser</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an agent user by its supplied ID.

Agent users are a merged view of the users created by individual apps.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.users.getAgentUser(agentUserId: "aus_1234567890")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentUserId:** `String` — The ID of the agent user to get.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">deleteAgentUser</a>(agentUserId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes the identifiers and user data that every app has saved for an agent user.
This is the same as calling `DELETE /users/{userId}` for each of the agent user's app users.

The agent user and its app users still exist afterwards, with no identifiers or user data.
Apps can keep writing to them; a later create or update adds data back to the same users.

Conversations, their messages and events are not modified, apart from the intelligent field values below. To wipe a conversation, use `DELETE /conversations/{conversationId}`.

If the ID belongs to an agent user that has been merged into another, the agent user it was merged into is wiped.

<Warning>This is a destructive operation and cannot be undone.</Warning>

### Intelligent fields

The agent user's intelligent field values are deleted too, and removed from their `INTELLIGENT_FIELD_VALUE_CHANGED` events; the events themselves are kept.
Unlike `DELETE /users/{userId}`, the wipe does not recompute the values. They can be computed again later from the user's remaining conversations, for example after the user sends another message; wipe those conversations first to prevent that.

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.users.deleteAgentUser(agentUserId: "aus_1234567890")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentUserId:** `String` — The ID of the agent user to wipe.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">createOrUpdate</a>(request: AppUserRequest, requestOptions: RequestOptions?) -> AppUserResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update an app user or create it if it doesn't exist.

<Warning>User data is not secret storage, even with `HIDDEN` visibility: `HIDDEN` only keeps a value away from the agent and masks it in agent user responses. Do not store credentials, tokens or other secrets in user data. To pass a per-user credential to your actions, send it as `transientData` on each ask request instead.</Warning>

When a metadata size limit is enforced for the agent, each `data` entry may be at most 8,192 bytes by default, counting the key and value together, plus one byte, in UTF-8. A larger entry returns a 400 that names the key.

<Note>**Required permission:** `ask:agent`. A user with `executionMode` `SIMULATION` also needs `create:simulations`.</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.users.createOrUpdate(request: AppUserRequest(
        data: [
            "name": UserData(
                value: "Joe",
                visibility: .visible
            )
        ],
        userId: EntityIdBase(
            referenceId: "user-0"
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `AppUserRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">get</a>(userId: String, appId: String?, requestOptions: RequestOptions?) -> AppUserResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an app user by its supplied ID.

Returns every user data value in full, including `HIDDEN` and `PARTIALLY_VISIBLE` ones.

<Note>**Required permission:** `read:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.users.get(userId: "user-0")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**userId:** `String` — The reference ID of the app user to get. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the app user to get. If not provided the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">delete</a>(userId: String, appId: String?, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes all identifiers and user data saved by the specified app for this user.
Does not modify data or identifiers saved by other apps.

The app user still exists afterwards, with no identifiers or user data, and the app can keep writing to it.
Conversations, their messages and events are not modified.
The agent user's intelligent field values are not deleted; they are recomputed without this app's data.
To wipe a conversation, use `DELETE /conversations/{conversationId}`. To wipe every app's data for a user, use `DELETE /agentusers/{agentUserId}`.

If this user is linked to a user from another app, it will not be unlinked. Unlinking of users is not yet supported.

<Warning>This is a destructive operation and cannot be undone.</Warning>

<Note>**Required permission:** `edit:agents`</Note>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.users.delete(userId: "user-0")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**userId:** `String` — The reference ID of the app user to delete. All other entity ID fields are inferred from the request.
    
</dd>
</dl>

<dl>
<dd>

**appId:** `String?` — The App ID of the app user to delete. If not provided the ID of the calling app will be used.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Voice
<details><summary><code>client.voice.<a href="/Sources/Resources/Voice/VoiceClient.swift">sessionToken</a>(request: VoiceSessionTokenRequest, requestOptions: RequestOptions?) -> VoiceSessionTokenResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a short-lived session token for authenticating voice connections.

Supports two token types:
- **webrtc**: A token for browser-based WebRTC calls. The `transport` field selects the token format:
  a token for the Maven telephony gateway (default) or a Twilio access token.
- **websocket**: An ES256 JWT for direct WebSocket connections to /v1/realtime/conversations

Session tokens are required before establishing any voice connection.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = MavenAGI(token: "<token>")

    _ = try await client.voice.sessionToken(request: VoiceSessionTokenRequest(
        appUserId: "x",
        type: .webrtc
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `VoiceSessionTokenRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

