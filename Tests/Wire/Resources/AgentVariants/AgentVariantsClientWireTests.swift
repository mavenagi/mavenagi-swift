import Foundation
import Testing
import Api

@Suite("AgentVariantsClient Wire Tests") struct AgentVariantsClientWireTests {
    @Test func createOrUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "variantId": {
                    "referenceId": "variant_123",
                    "appId": "zendesk",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "AGENT_VARIANT"
                  },
                  "status": "ACTIVE",
                  "title": "Agent Variant 123",
                  "description": "This variant is used for support agents.",
                  "workingSetRevision": 0,
                  "createdAt": "2024-01-01T12:00:00Z",
                  "updatedAt": "2024-01-02T12:00:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AgentVariantResponse(
            variantId: EntityId(
                referenceId: "variant_123",
                appId: "zendesk",
                organizationId: "acme",
                agentId: "support",
                type: .agentVariant
            ),
            status: .active,
            title: Optional("Agent Variant 123"),
            description: Optional("This variant is used for support agents."),
            workingSetRevision: 0,
            createdAt: Optional(try! Date("2024-01-01T12:00:00Z", strategy: .iso8601)),
            updatedAt: Optional(try! Date("2024-01-02T12:00:00Z", strategy: .iso8601))
        )
        let response = try await client.agentVariants.createOrUpdate(
            request: AgentVariantRequest(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "number": 0,
                  "size": 2,
                  "totalElements": 2,
                  "totalPages": 1,
                  "data": [
                    {
                      "variantId": {
                        "referenceId": "variant_123",
                        "appId": "zendesk",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "AGENT_VARIANT"
                      },
                      "status": "ACTIVE",
                      "title": "Support Agent Variant 123",
                      "description": "This variant is used for testing.",
                      "baseVariantId": null,
                      "workingSetRevision": 0,
                      "createdAt": "2024-01-01T12:00:00Z",
                      "updatedAt": "2024-01-02T12:00:00Z"
                    },
                    {
                      "variantId": {
                        "referenceId": "variant_456",
                        "appId": "zendesk",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "AGENT_VARIANT"
                      },
                      "status": "INACTIVE",
                      "title": "Sales Agent Variant 456",
                      "description": "This variant is used for sales agents.",
                      "baseVariantId": null,
                      "workingSetRevision": 0,
                      "createdAt": "2024-02-01T12:00:00Z",
                      "updatedAt": "2024-02-02T12:00:00Z"
                    }
                  ]
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListAgentVariantsResponse(
            number: 0,
            size: 2,
            totalElements: 2,
            totalPages: 1,
            data: [
                AgentVariantResponse(
                    variantId: EntityId(
                        referenceId: "variant_123",
                        appId: "zendesk",
                        organizationId: "acme",
                        agentId: "support",
                        type: .agentVariant
                    ),
                    status: .active,
                    title: Optional("Support Agent Variant 123"),
                    description: Optional("This variant is used for testing."),
                    workingSetRevision: 0,
                    createdAt: Optional(try! Date("2024-01-01T12:00:00Z", strategy: .iso8601)),
                    updatedAt: Optional(try! Date("2024-01-02T12:00:00Z", strategy: .iso8601))
                ),
                AgentVariantResponse(
                    variantId: EntityId(
                        referenceId: "variant_456",
                        appId: "zendesk",
                        organizationId: "acme",
                        agentId: "support",
                        type: .agentVariant
                    ),
                    status: .inactive,
                    title: Optional("Sales Agent Variant 456"),
                    description: Optional("This variant is used for sales agents."),
                    workingSetRevision: 0,
                    createdAt: Optional(try! Date("2024-02-01T12:00:00Z", strategy: .iso8601)),
                    updatedAt: Optional(try! Date("2024-02-02T12:00:00Z", strategy: .iso8601))
                )
            ]
        )
        let response = try await client.agentVariants.list(
            request: AgentVariantListRequest(
                page: 0,
                size: 20,
                sortDesc: true
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func search1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "number": 0,
                  "size": 20,
                  "totalElements": 2,
                  "totalPages": 1,
                  "data": [
                    {
                      "variantId": {
                        "referenceId": "variant_123",
                        "appId": "zendesk",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "AGENT_VARIANT"
                      },
                      "status": "ACTIVE",
                      "title": "Support agent",
                      "workingSetRevision": 0,
                      "createdAt": "2024-01-01T12:00:00Z",
                      "updatedAt": "2024-01-02T12:00:00Z",
                      "traffic": {
                        "hasLiveTraffic": true,
                        "allocation": {
                          "type": "fraction",
                          "fraction": 0.95
                        }
                      },
                      "stagedEditCount": 0
                    },
                    {
                      "variantId": {
                        "referenceId": "variant_456",
                        "appId": "zendesk",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "AGENT_VARIANT"
                      },
                      "status": "ACTIVE",
                      "title": "Support agent, shorter greeting",
                      "baseVariantId": {
                        "referenceId": "variant_123",
                        "appId": "zendesk",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "AGENT_VARIANT"
                      },
                      "workingSetRevision": 0,
                      "createdAt": "2024-01-03T12:00:00Z",
                      "updatedAt": "2024-01-04T12:00:00Z",
                      "traffic": {
                        "hasLiveTraffic": true,
                        "allocation": {
                          "type": "fraction",
                          "fraction": 0.05
                        }
                      },
                      "stagedEditCount": 0
                    }
                  ]
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AgentVariantsSearchResponse(
            number: 0,
            size: 20,
            totalElements: 2,
            totalPages: 1,
            data: [
                AgentVariantSearchResult(
                    variantId: EntityId(
                        referenceId: "variant_123",
                        appId: "zendesk",
                        organizationId: "acme",
                        agentId: "support",
                        type: .agentVariant
                    ),
                    status: .active,
                    title: Optional("Support agent"),
                    workingSetRevision: 0,
                    createdAt: Optional(try! Date("2024-01-01T12:00:00Z", strategy: .iso8601)),
                    updatedAt: Optional(try! Date("2024-01-02T12:00:00Z", strategy: .iso8601)),
                    traffic: AgentVariantTraffic(
                        hasLiveTraffic: true,
                        allocation: Optional(.fraction(
                            .init(
                                fraction: 0.95
                            )
                        ))
                    ),
                    stagedEditCount: 0
                ),
                AgentVariantSearchResult(
                    variantId: EntityId(
                        referenceId: "variant_456",
                        appId: "zendesk",
                        organizationId: "acme",
                        agentId: "support",
                        type: .agentVariant
                    ),
                    status: .active,
                    title: Optional("Support agent, shorter greeting"),
                    baseVariantId: Optional(EntityId(
                        referenceId: "variant_123",
                        appId: "zendesk",
                        organizationId: "acme",
                        agentId: "support",
                        type: .agentVariant
                    )),
                    workingSetRevision: 0,
                    createdAt: Optional(try! Date("2024-01-03T12:00:00Z", strategy: .iso8601)),
                    updatedAt: Optional(try! Date("2024-01-04T12:00:00Z", strategy: .iso8601)),
                    traffic: AgentVariantTraffic(
                        hasLiveTraffic: true,
                        allocation: Optional(.fraction(
                            .init(
                                fraction: 0.05
                            )
                        ))
                    ),
                    stagedEditCount: 0
                )
            ]
        )
        let response = try await client.agentVariants.search(
            request: AgentVariantsSearchRequest(
                filter: AgentVariantFilter(
                    live: true
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func get1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "variantId": {
                    "referenceId": "variant_123",
                    "appId": "zendesk",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "AGENT_VARIANT"
                  },
                  "status": "ACTIVE",
                  "title": "Agent Variant 123",
                  "description": "This variant is used for support agents.",
                  "workingSetRevision": 0,
                  "createdAt": "2024-01-01T12:00:00Z",
                  "updatedAt": "2024-01-02T12:00:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AgentVariantResponse(
            variantId: EntityId(
                referenceId: "variant_123",
                appId: "zendesk",
                organizationId: "acme",
                agentId: "support",
                type: .agentVariant
            ),
            status: .active,
            title: Optional("Agent Variant 123"),
            description: Optional("This variant is used for support agents."),
            workingSetRevision: 0,
            createdAt: Optional(try! Date("2024-01-01T12:00:00Z", strategy: .iso8601)),
            updatedAt: Optional(try! Date("2024-01-02T12:00:00Z", strategy: .iso8601))
        )
        let response = try await client.agentVariants.get(
            variantReferenceId: "variantReferenceId_123",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func patch1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "variantId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "status": "ACTIVE",
                  "title": "title",
                  "description": "description",
                  "baseVariantId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "committedFromVariantId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "workingSetRevision": 1000000,
                  "createdAt": "2024-01-15T09:30:00Z",
                  "createdBy": {
                    "mavenUserId": {
                      "level": "AGENT",
                      "organizationId": "organizationId",
                      "agentId": "agentId",
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "name": "name",
                    "actingAppId": "actingAppId"
                  },
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "updatedBy": {
                    "mavenUserId": {
                      "level": "AGENT",
                      "organizationId": "organizationId",
                      "agentId": "agentId",
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "name": "name",
                    "actingAppId": "actingAppId"
                  }
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AgentVariantResponse(
            variantId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            status: .active,
            title: Optional("title"),
            description: Optional("description"),
            baseVariantId: Optional(EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            )),
            committedFromVariantId: Optional(EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            )),
            workingSetRevision: 1000000,
            createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            createdBy: Optional(ChangeAuthor(
                mavenUserId: Optional(.agent(
                    .init(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                )),
                name: Optional("name"),
                actingAppId: Optional("actingAppId")
            )),
            updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            updatedBy: Optional(ChangeAuthor(
                mavenUserId: Optional(.agent(
                    .init(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                )),
                name: Optional("name"),
                actingAppId: Optional("actingAppId")
            ))
        )
        let response = try await client.agentVariants.patch(
            variantReferenceId: "variantReferenceId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateTrafficConfig1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "trafficConfigId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "revisionSequence": 1000000,
                  "rules": [
                    {
                      "variantId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "percentage": 1.1,
                      "condition": "condition"
                    },
                    {
                      "variantId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "percentage": 1.1,
                      "condition": "condition"
                    }
                  ],
                  "createdAt": "2024-01-15T09:30:00Z",
                  "createdBy": {
                    "mavenUserId": {
                      "level": "AGENT",
                      "organizationId": "organizationId",
                      "agentId": "agentId",
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "name": "name",
                    "actingAppId": "actingAppId"
                  }
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TrafficConfigResponse(
            trafficConfigId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            revisionSequence: 1000000,
            rules: [
                TrafficRule(
                    variantId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    percentage: 1.1,
                    condition: "condition"
                ),
                TrafficRule(
                    variantId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    percentage: 1.1,
                    condition: "condition"
                )
            ],
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdBy: Optional(ChangeAuthor(
                mavenUserId: Optional(.agent(
                    .init(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                )),
                name: Optional("name"),
                actingAppId: Optional("actingAppId")
            ))
        )
        let response = try await client.agentVariants.updateTrafficConfig(
            request: UpdateTrafficConfigRequest(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getTrafficConfig1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "trafficConfigId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "revisionSequence": 1000000,
                  "rules": [
                    {
                      "variantId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "percentage": 1.1,
                      "condition": "condition"
                    },
                    {
                      "variantId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "percentage": 1.1,
                      "condition": "condition"
                    }
                  ],
                  "createdAt": "2024-01-15T09:30:00Z",
                  "createdBy": {
                    "mavenUserId": {
                      "level": "AGENT",
                      "organizationId": "organizationId",
                      "agentId": "agentId",
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "name": "name",
                    "actingAppId": "actingAppId"
                  }
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TrafficConfigResponse(
            trafficConfigId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            revisionSequence: 1000000,
            rules: [
                TrafficRule(
                    variantId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    percentage: 1.1,
                    condition: "condition"
                ),
                TrafficRule(
                    variantId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    percentage: 1.1,
                    condition: "condition"
                )
            ],
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdBy: Optional(ChangeAuthor(
                mavenUserId: Optional(.agent(
                    .init(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                )),
                name: Optional("name"),
                actingAppId: Optional("actingAppId")
            ))
        )
        let response = try await client.agentVariants.getTrafficConfig(
            trafficConfigReferenceId: "trafficConfigReferenceId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getActiveTrafficConfig1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "trafficConfigId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "revisionSequence": 1000000,
                  "rules": [
                    {
                      "variantId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "percentage": 1.1,
                      "condition": "condition"
                    },
                    {
                      "variantId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "percentage": 1.1,
                      "condition": "condition"
                    }
                  ],
                  "createdAt": "2024-01-15T09:30:00Z",
                  "createdBy": {
                    "mavenUserId": {
                      "level": "AGENT",
                      "organizationId": "organizationId",
                      "agentId": "agentId",
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "name": "name",
                    "actingAppId": "actingAppId"
                  }
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TrafficConfigResponse(
            trafficConfigId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            revisionSequence: 1000000,
            rules: [
                TrafficRule(
                    variantId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    percentage: 1.1,
                    condition: "condition"
                ),
                TrafficRule(
                    variantId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    percentage: 1.1,
                    condition: "condition"
                )
            ],
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            createdBy: Optional(ChangeAuthor(
                mavenUserId: Optional(.agent(
                    .init(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                )),
                name: Optional("name"),
                actingAppId: Optional("actingAppId")
            ))
        )
        let response = try await client.agentVariants.getActiveTrafficConfig(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func listTrafficConfigs1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": [
                    {
                      "trafficConfigId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "revisionSequence": 1000000,
                      "rules": [
                        {
                          "variantId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "percentage": 1.1,
                          "condition": "condition"
                        },
                        {
                          "variantId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "percentage": 1.1,
                          "condition": "condition"
                        }
                      ],
                      "createdAt": "2024-01-15T09:30:00Z",
                      "createdBy": {
                        "mavenUserId": {
                          "level": "AGENT",
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "name": "name",
                        "actingAppId": "actingAppId"
                      }
                    },
                    {
                      "trafficConfigId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "revisionSequence": 1000000,
                      "rules": [
                        {
                          "variantId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "percentage": 1.1,
                          "condition": "condition"
                        },
                        {
                          "variantId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "percentage": 1.1,
                          "condition": "condition"
                        }
                      ],
                      "createdAt": "2024-01-15T09:30:00Z",
                      "createdBy": {
                        "mavenUserId": {
                          "level": "AGENT",
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "name": "name",
                        "actingAppId": "actingAppId"
                      }
                    }
                  ],
                  "number": 1,
                  "size": 1,
                  "totalElements": 1000000,
                  "totalPages": 1
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListTrafficConfigsResponse(
            data: [
                TrafficConfigResponse(
                    trafficConfigId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    revisionSequence: 1000000,
                    rules: [
                        TrafficRule(
                            variantId: EntityId(
                                organizationId: "organizationId",
                                agentId: "agentId",
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            percentage: 1.1,
                            condition: "condition"
                        ),
                        TrafficRule(
                            variantId: EntityId(
                                organizationId: "organizationId",
                                agentId: "agentId",
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            percentage: 1.1,
                            condition: "condition"
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdBy: Optional(ChangeAuthor(
                        mavenUserId: Optional(.agent(
                            .init(
                                organizationId: "organizationId",
                                agentId: "agentId",
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        )),
                        name: Optional("name"),
                        actingAppId: Optional("actingAppId")
                    ))
                ),
                TrafficConfigResponse(
                    trafficConfigId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    revisionSequence: 1000000,
                    rules: [
                        TrafficRule(
                            variantId: EntityId(
                                organizationId: "organizationId",
                                agentId: "agentId",
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            percentage: 1.1,
                            condition: "condition"
                        ),
                        TrafficRule(
                            variantId: EntityId(
                                organizationId: "organizationId",
                                agentId: "agentId",
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            percentage: 1.1,
                            condition: "condition"
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdBy: Optional(ChangeAuthor(
                        mavenUserId: Optional(.agent(
                            .init(
                                organizationId: "organizationId",
                                agentId: "agentId",
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        )),
                        name: Optional("name"),
                        actingAppId: Optional("actingAppId")
                    ))
                )
            ],
            number: 1,
            size: 1,
            totalElements: 1000000,
            totalPages: 1
        )
        let response = try await client.agentVariants.listTrafficConfigs(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func listEdits1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "variantId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "workingSetRevision": 1000000,
                  "data": [
                    {
                      "editType": "intelligentField",
                      "edit": {
                        "entityId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "debugInfo": {
                          "version": 1000000,
                          "parentVersion": 1000000
                        },
                        "payload": {
                          "name": "name",
                          "description": "description",
                          "status": "ACTIVE",
                          "validationType": "STRING",
                          "definition": "definition",
                          "enumOptions": [
                            {
                              "value": "value",
                              "label": "label",
                              "description": "description"
                            },
                            {
                              "value": "value",
                              "label": "label",
                              "description": "description"
                            }
                          ]
                        },
                        "updatedAt": "2024-01-15T09:30:00Z",
                        "updatedBy": {
                          "mavenUserId": {
                            "level": "AGENT",
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "name": "name",
                          "actingAppId": "actingAppId"
                        }
                      }
                    },
                    {
                      "editType": "intelligentField",
                      "edit": {
                        "entityId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "debugInfo": {
                          "version": 1000000,
                          "parentVersion": 1000000
                        },
                        "payload": {
                          "name": "name",
                          "description": "description",
                          "status": "ACTIVE",
                          "validationType": "STRING",
                          "definition": "definition",
                          "enumOptions": [
                            {
                              "value": "value",
                              "label": "label",
                              "description": "description"
                            },
                            {
                              "value": "value",
                              "label": "label",
                              "description": "description"
                            }
                          ]
                        },
                        "updatedAt": "2024-01-15T09:30:00Z",
                        "updatedBy": {
                          "mavenUserId": {
                            "level": "AGENT",
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "name": "name",
                          "actingAppId": "actingAppId"
                        }
                      }
                    }
                  ],
                  "agentSettingEdits": {
                    "staged": {
                      "systemFallbackMessage": "systemFallbackMessage",
                      "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText"
                    },
                    "cleared": [
                      "SYSTEM_FALLBACK_MESSAGE"
                    ],
                    "debugInfo": {
                      "SYSTEM_FALLBACK_MESSAGE": {
                        "version": 1000000,
                        "parentVersion": 1000000
                      }
                    },
                    "updatedAt": {
                      "SYSTEM_FALLBACK_MESSAGE": "2024-01-15T09:30:00Z"
                    },
                    "updatedBy": {
                      "SYSTEM_FALLBACK_MESSAGE": {
                        "mavenUserId": {
                          "level": "AGENT",
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "name": "name",
                        "actingAppId": "actingAppId"
                      }
                    }
                  },
                  "number": 1,
                  "size": 1,
                  "totalElements": 1000000,
                  "totalPages": 1
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = WorkingSetEditsResponse(
            variantId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            workingSetRevision: 1000000,
            data: [
                .intelligentField(
                    .init(
                        edit: IntelligentFieldEdit(
                            entityId: EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            debugInfo: VariantDebugInfo(
                                version: 1000000,
                                parentVersion: Optional(1000000)
                            ),
                            payload: IntelligentFieldPayload(
                                name: "name",
                                description: Optional("description"),
                                status: Optional(.active),
                                validationType: .string,
                                definition: "definition",
                                enumOptions: Optional([
                                    EnumOption(
                                        value: "value",
                                        label: Optional("label"),
                                        description: Optional("description")
                                    ),
                                    EnumOption(
                                        value: "value",
                                        label: Optional("label"),
                                        description: Optional("description")
                                    )
                                ])
                            ),
                            updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                            updatedBy: Optional(ChangeAuthor(
                                mavenUserId: Optional(.agent(
                                    .init(
                                        organizationId: "organizationId",
                                        agentId: "agentId",
                                        type: .agent,
                                        appId: "appId",
                                        referenceId: "x"
                                    )
                                )),
                                name: Optional("name"),
                                actingAppId: Optional("actingAppId")
                            ))
                        )
                    )
                ),
                .intelligentField(
                    .init(
                        edit: IntelligentFieldEdit(
                            entityId: EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            debugInfo: VariantDebugInfo(
                                version: 1000000,
                                parentVersion: Optional(1000000)
                            ),
                            payload: IntelligentFieldPayload(
                                name: "name",
                                description: Optional("description"),
                                status: Optional(.active),
                                validationType: .string,
                                definition: "definition",
                                enumOptions: Optional([
                                    EnumOption(
                                        value: "value",
                                        label: Optional("label"),
                                        description: Optional("description")
                                    ),
                                    EnumOption(
                                        value: "value",
                                        label: Optional("label"),
                                        description: Optional("description")
                                    )
                                ])
                            ),
                            updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                            updatedBy: Optional(ChangeAuthor(
                                mavenUserId: Optional(.agent(
                                    .init(
                                        organizationId: "organizationId",
                                        agentId: "agentId",
                                        type: .agent,
                                        appId: "appId",
                                        referenceId: "x"
                                    )
                                )),
                                name: Optional("name"),
                                actingAppId: Optional("actingAppId")
                            ))
                        )
                    )
                )
            ],
            agentSettingEdits: Optional(AgentSettingEdits(
                staged: VersionedAgentSettings(
                    systemFallbackMessage: Optional("systemFallbackMessage"),
                    contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText")
                ),
                cleared: [],
                debugInfo: [
                    .systemFallbackMessage: VariantDebugInfo(
                        version: 1000000,
                        parentVersion: Optional(1000000)
                    )
                ],
                updatedAt: [
                    .systemFallbackMessage: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ],
                updatedBy: Optional([
                    .systemFallbackMessage: ChangeAuthor(
                        mavenUserId: Optional(.agent(
                            .init(
                                organizationId: "organizationId",
                                agentId: "agentId",
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        )),
                        name: Optional("name"),
                        actingAppId: Optional("actingAppId")
                    )
                ])
            )),
            number: 1,
            size: 1,
            totalElements: 1000000,
            totalPages: 1
        )
        let response = try await client.agentVariants.listEdits(
            variantReferenceId: "variantReferenceId",
            request: WorkingSetEditsRequest(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getEntityEdit1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "entityId": {
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "edit": {
                    "editType": "intelligentField",
                    "edit": {
                      "entityId": {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "debugInfo": {
                        "version": 1000000,
                        "parentVersion": 1000000
                      },
                      "payload": {
                        "name": "name",
                        "description": "description",
                        "status": "ACTIVE",
                        "validationType": "STRING",
                        "definition": "definition",
                        "enumOptions": [
                          {
                            "value": "value",
                            "label": "label",
                            "description": "description"
                          },
                          {
                            "value": "value",
                            "label": "label",
                            "description": "description"
                          }
                        ]
                      },
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "updatedBy": {
                        "mavenUserId": {
                          "level": "AGENT",
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "name": "name",
                        "actingAppId": "actingAppId"
                      }
                    }
                  }
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EntityEditResponse(
            entityId: EntityIdWithoutAgent(
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            edit: .intelligentField(
                .init(
                    edit: IntelligentFieldEdit(
                        entityId: EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        debugInfo: VariantDebugInfo(
                            version: 1000000,
                            parentVersion: Optional(1000000)
                        ),
                        payload: IntelligentFieldPayload(
                            name: "name",
                            description: Optional("description"),
                            status: Optional(.active),
                            validationType: .string,
                            definition: "definition",
                            enumOptions: Optional([
                                EnumOption(
                                    value: "value",
                                    label: Optional("label"),
                                    description: Optional("description")
                                ),
                                EnumOption(
                                    value: "value",
                                    label: Optional("label"),
                                    description: Optional("description")
                                )
                            ])
                        ),
                        updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        updatedBy: Optional(ChangeAuthor(
                            mavenUserId: Optional(.agent(
                                .init(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                )
                            )),
                            name: Optional("name"),
                            actingAppId: Optional("actingAppId")
                        ))
                    )
                )
            )
        )
        let response = try await client.agentVariants.getEntityEdit(
            variantReferenceId: "variantReferenceId",
            request: .init(entityId: EntityIdWithoutAgent(
                type: .agent,
                appId: "appId",
                referenceId: "x"
            )),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getSettingEdit1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "staged": {
                    "systemFallbackMessage": "systemFallbackMessage",
                    "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText"
                  },
                  "cleared": [
                    "SYSTEM_FALLBACK_MESSAGE"
                  ],
                  "debugInfo": {
                    "SYSTEM_FALLBACK_MESSAGE": {
                      "version": 1000000,
                      "parentVersion": 1000000
                    }
                  },
                  "updatedAt": {
                    "SYSTEM_FALLBACK_MESSAGE": "2024-01-15T09:30:00Z"
                  },
                  "updatedBy": {
                    "SYSTEM_FALLBACK_MESSAGE": {
                      "mavenUserId": {
                        "level": "AGENT",
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "name": "name",
                      "actingAppId": "actingAppId"
                    }
                  }
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AgentSettingEdits(
            staged: VersionedAgentSettings(
                systemFallbackMessage: Optional("systemFallbackMessage"),
                contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText")
            ),
            cleared: [],
            debugInfo: [
                .systemFallbackMessage: VariantDebugInfo(
                    version: 1000000,
                    parentVersion: Optional(1000000)
                )
            ],
            updatedAt: [
                .systemFallbackMessage: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            ],
            updatedBy: Optional([
                .systemFallbackMessage: ChangeAuthor(
                    mavenUserId: Optional(.agent(
                        .init(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        )
                    )),
                    name: Optional("name"),
                    actingAppId: Optional("actingAppId")
                )
            ])
        )
        let response = try await client.agentVariants.getSettingEdit(
            variantReferenceId: "variantReferenceId",
            request: .init(setting: .systemFallbackMessage),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func diffWorkingSet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "variantId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "workingSetRevision": 1000000,
                  "differences": {
                    "intelligentFields": [
                      {
                        "type": "added",
                        "after": {
                          "fieldId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "entityType": "AGENT",
                          "variantId": {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "validationType": "STRING",
                          "definition": "definition",
                          "enumOptions": [
                            {
                              "value": "value",
                              "label": "label",
                              "description": "description"
                            },
                            {
                              "value": "value",
                              "label": "label",
                              "description": "description"
                            }
                          ],
                          "name": "name",
                          "description": "description",
                          "createdAt": "2024-01-15T09:30:00Z",
                          "updatedAt": "2024-01-15T09:30:00Z",
                          "status": "ACTIVE",
                          "createdBy": {
                            "mavenUserId": {
                              "level": "AGENT",
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "actingAppId": "actingAppId"
                          },
                          "updatedBy": {
                            "mavenUserId": {
                              "level": "AGENT",
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "actingAppId": "actingAppId"
                          }
                        }
                      },
                      {
                        "type": "added",
                        "after": {
                          "fieldId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "entityType": "AGENT",
                          "variantId": {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "validationType": "STRING",
                          "definition": "definition",
                          "enumOptions": [
                            {
                              "value": "value",
                              "label": "label",
                              "description": "description"
                            },
                            {
                              "value": "value",
                              "label": "label",
                              "description": "description"
                            }
                          ],
                          "name": "name",
                          "description": "description",
                          "createdAt": "2024-01-15T09:30:00Z",
                          "updatedAt": "2024-01-15T09:30:00Z",
                          "status": "ACTIVE",
                          "createdBy": {
                            "mavenUserId": {
                              "level": "AGENT",
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "actingAppId": "actingAppId"
                          },
                          "updatedBy": {
                            "mavenUserId": {
                              "level": "AGENT",
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "actingAppId": "actingAppId"
                          }
                        }
                      }
                    ],
                    "charters": [
                      {
                        "type": "added",
                        "after": {
                          "charterId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "parentCharterId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "childCharterIds": [
                            {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            }
                          ],
                          "segmentId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "precondition": {
                            "preconditionType": "user",
                            "key": "key",
                            "value": "value",
                            "values": [
                              "values",
                              "values"
                            ],
                            "fieldCondition": {
                              "fieldValidationType": "string",
                              "value": {
                                "opType": "comparison",
                                "operator": "EQ",
                                "value": "value"
                              }
                            },
                            "operator": "NOT"
                          },
                          "status": "ACTIVE",
                          "type": "STANDARD",
                          "childrenExclusionPolicy": "DEFAULT",
                          "userRank": 1,
                          "references": {
                            "knowledgeBaseIds": [
                              {
                                "organizationId": "organizationId",
                                "agentId": "agentId",
                                "type": "AGENT",
                                "appId": "appId",
                                "referenceId": "x"
                              }
                            ],
                            "knowledgeBases": [
                              {
                                "knowledgeBaseId": {
                                  "organizationId": "organizationId",
                                  "agentId": "agentId",
                                  "type": "AGENT",
                                  "appId": "appId",
                                  "referenceId": "x"
                                }
                              },
                              {
                                "knowledgeBaseId": {
                                  "organizationId": "organizationId",
                                  "agentId": "agentId",
                                  "type": "AGENT",
                                  "appId": "appId",
                                  "referenceId": "x"
                                }
                              }
                            ],
                            "actionIds": [
                              {
                                "organizationId": "organizationId",
                                "agentId": "agentId",
                                "type": "AGENT",
                                "appId": "appId",
                                "referenceId": "x"
                              }
                            ]
                          },
                          "createdAt": "2024-01-15T09:30:00Z",
                          "updatedAt": "2024-01-15T09:30:00Z",
                          "createdBy": {
                            "mavenUserId": {
                              "level": "AGENT",
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "actingAppId": "actingAppId"
                          },
                          "updatedBy": {
                            "mavenUserId": {
                              "level": "AGENT",
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "actingAppId": "actingAppId"
                          },
                          "name": "name",
                          "variantId": {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "description": "description",
                          "manual": "manual"
                        }
                      },
                      {
                        "type": "added",
                        "after": {
                          "charterId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "parentCharterId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "childCharterIds": [
                            {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            }
                          ],
                          "segmentId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "precondition": {
                            "preconditionType": "user",
                            "key": "key",
                            "value": "value",
                            "values": [
                              "values",
                              "values"
                            ],
                            "fieldCondition": {
                              "fieldValidationType": "string",
                              "value": {
                                "opType": "comparison",
                                "operator": "EQ",
                                "value": "value"
                              }
                            },
                            "operator": "NOT"
                          },
                          "status": "ACTIVE",
                          "type": "STANDARD",
                          "childrenExclusionPolicy": "DEFAULT",
                          "userRank": 1,
                          "references": {
                            "knowledgeBaseIds": [
                              {
                                "organizationId": "organizationId",
                                "agentId": "agentId",
                                "type": "AGENT",
                                "appId": "appId",
                                "referenceId": "x"
                              }
                            ],
                            "knowledgeBases": [
                              {
                                "knowledgeBaseId": {
                                  "organizationId": "organizationId",
                                  "agentId": "agentId",
                                  "type": "AGENT",
                                  "appId": "appId",
                                  "referenceId": "x"
                                }
                              },
                              {
                                "knowledgeBaseId": {
                                  "organizationId": "organizationId",
                                  "agentId": "agentId",
                                  "type": "AGENT",
                                  "appId": "appId",
                                  "referenceId": "x"
                                }
                              }
                            ],
                            "actionIds": [
                              {
                                "organizationId": "organizationId",
                                "agentId": "agentId",
                                "type": "AGENT",
                                "appId": "appId",
                                "referenceId": "x"
                              }
                            ]
                          },
                          "createdAt": "2024-01-15T09:30:00Z",
                          "updatedAt": "2024-01-15T09:30:00Z",
                          "createdBy": {
                            "mavenUserId": {
                              "level": "AGENT",
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "actingAppId": "actingAppId"
                          },
                          "updatedBy": {
                            "mavenUserId": {
                              "level": "AGENT",
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "actingAppId": "actingAppId"
                          },
                          "name": "name",
                          "variantId": {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "description": "description",
                          "manual": "manual"
                        }
                      }
                    ],
                    "agentSettings": {
                      "changed": [
                        "SYSTEM_FALLBACK_MESSAGE"
                      ],
                      "before": {
                        "systemFallbackMessage": "systemFallbackMessage",
                        "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText"
                      },
                      "after": {
                        "systemFallbackMessage": "systemFallbackMessage",
                        "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText"
                      }
                    }
                  }
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = WorkingSetDiffResponse(
            variantId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            workingSetRevision: 1000000,
            differences: AgentVariantDiff(
                intelligentFields: [
                    .added(
                        .init(
                            after: IntelligentFieldResponse(
                                fieldId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                entityType: .agent,
                                variantId: Optional(EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                )),
                                validationType: .string,
                                definition: "definition",
                                enumOptions: Optional([
                                    EnumOption(
                                        value: "value",
                                        label: Optional("label"),
                                        description: Optional("description")
                                    ),
                                    EnumOption(
                                        value: "value",
                                        label: Optional("label"),
                                        description: Optional("description")
                                    )
                                ]),
                                name: "name",
                                description: Optional("description"),
                                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                status: .active,
                                createdBy: Optional(ChangeAuthor(
                                    mavenUserId: Optional(.agent(
                                        .init(
                                            organizationId: "organizationId",
                                            agentId: "agentId",
                                            type: .agent,
                                            appId: "appId",
                                            referenceId: "x"
                                        )
                                    )),
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                )),
                                updatedBy: Optional(ChangeAuthor(
                                    mavenUserId: Optional(.agent(
                                        .init(
                                            organizationId: "organizationId",
                                            agentId: "agentId",
                                            type: .agent,
                                            appId: "appId",
                                            referenceId: "x"
                                        )
                                    )),
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                ))
                            )
                        )
                    ),
                    .added(
                        .init(
                            after: IntelligentFieldResponse(
                                fieldId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                entityType: .agent,
                                variantId: Optional(EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                )),
                                validationType: .string,
                                definition: "definition",
                                enumOptions: Optional([
                                    EnumOption(
                                        value: "value",
                                        label: Optional("label"),
                                        description: Optional("description")
                                    ),
                                    EnumOption(
                                        value: "value",
                                        label: Optional("label"),
                                        description: Optional("description")
                                    )
                                ]),
                                name: "name",
                                description: Optional("description"),
                                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                status: .active,
                                createdBy: Optional(ChangeAuthor(
                                    mavenUserId: Optional(.agent(
                                        .init(
                                            organizationId: "organizationId",
                                            agentId: "agentId",
                                            type: .agent,
                                            appId: "appId",
                                            referenceId: "x"
                                        )
                                    )),
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                )),
                                updatedBy: Optional(ChangeAuthor(
                                    mavenUserId: Optional(.agent(
                                        .init(
                                            organizationId: "organizationId",
                                            agentId: "agentId",
                                            type: .agent,
                                            appId: "appId",
                                            referenceId: "x"
                                        )
                                    )),
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                ))
                            )
                        )
                    )
                ],
                charters: [
                    .added(
                        .init(
                            after: CharterResponse(
                                charterId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                parentCharterId: Optional(EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                )),
                                childCharterIds: [
                                    EntityId(
                                        organizationId: "organizationId",
                                        agentId: "agentId",
                                        type: .agent,
                                        appId: "appId",
                                        referenceId: "x"
                                    ),
                                    EntityId(
                                        organizationId: "organizationId",
                                        agentId: "agentId",
                                        type: .agent,
                                        appId: "appId",
                                        referenceId: "x"
                                    )
                                ],
                                precondition: Optional(.user(
                                    .init(
                                        key: "key",
                                        value: Optional("value"),
                                        values: Optional([
                                            "values",
                                            "values"
                                        ]),
                                        fieldCondition: Optional(.comparison(
                                            .init(
                                                operator: .eq,
                                                value: "value"
                                            )
                                        )),
                                        operator: Optional(.not)
                                    )
                                )),
                                status: .active,
                                type: Optional(.standard),
                                childrenExclusionPolicy: Optional(.default),
                                userRank: 1,
                                references: CharterReferences(
                                    knowledgeBases: Optional([
                                        CharterKnowledgeBaseReference(
                                            knowledgeBaseId: EntityId(
                                                organizationId: "organizationId",
                                                agentId: "agentId",
                                                type: .agent,
                                                appId: "appId",
                                                referenceId: "x"
                                            )
                                        ),
                                        CharterKnowledgeBaseReference(
                                            knowledgeBaseId: EntityId(
                                                organizationId: "organizationId",
                                                agentId: "agentId",
                                                type: .agent,
                                                appId: "appId",
                                                referenceId: "x"
                                            )
                                        )
                                    ]),
                                    actionIds: []
                                ),
                                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                createdBy: Optional(ChangeAuthor(
                                    mavenUserId: Optional(.agent(
                                        .init(
                                            organizationId: "organizationId",
                                            agentId: "agentId",
                                            type: .agent,
                                            appId: "appId",
                                            referenceId: "x"
                                        )
                                    )),
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                )),
                                updatedBy: Optional(ChangeAuthor(
                                    mavenUserId: Optional(.agent(
                                        .init(
                                            organizationId: "organizationId",
                                            agentId: "agentId",
                                            type: .agent,
                                            appId: "appId",
                                            referenceId: "x"
                                        )
                                    )),
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                )),
                                name: "name",
                                variantId: Optional(EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                )),
                                description: Optional("description"),
                                manual: Optional("manual")
                            )
                        )
                    ),
                    .added(
                        .init(
                            after: CharterResponse(
                                charterId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                parentCharterId: Optional(EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                )),
                                childCharterIds: [
                                    EntityId(
                                        organizationId: "organizationId",
                                        agentId: "agentId",
                                        type: .agent,
                                        appId: "appId",
                                        referenceId: "x"
                                    ),
                                    EntityId(
                                        organizationId: "organizationId",
                                        agentId: "agentId",
                                        type: .agent,
                                        appId: "appId",
                                        referenceId: "x"
                                    )
                                ],
                                precondition: Optional(.user(
                                    .init(
                                        key: "key",
                                        value: Optional("value"),
                                        values: Optional([
                                            "values",
                                            "values"
                                        ]),
                                        fieldCondition: Optional(.comparison(
                                            .init(
                                                operator: .eq,
                                                value: "value"
                                            )
                                        )),
                                        operator: Optional(.not)
                                    )
                                )),
                                status: .active,
                                type: Optional(.standard),
                                childrenExclusionPolicy: Optional(.default),
                                userRank: 1,
                                references: CharterReferences(
                                    knowledgeBases: Optional([
                                        CharterKnowledgeBaseReference(
                                            knowledgeBaseId: EntityId(
                                                organizationId: "organizationId",
                                                agentId: "agentId",
                                                type: .agent,
                                                appId: "appId",
                                                referenceId: "x"
                                            )
                                        ),
                                        CharterKnowledgeBaseReference(
                                            knowledgeBaseId: EntityId(
                                                organizationId: "organizationId",
                                                agentId: "agentId",
                                                type: .agent,
                                                appId: "appId",
                                                referenceId: "x"
                                            )
                                        )
                                    ]),
                                    actionIds: []
                                ),
                                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                                createdBy: Optional(ChangeAuthor(
                                    mavenUserId: Optional(.agent(
                                        .init(
                                            organizationId: "organizationId",
                                            agentId: "agentId",
                                            type: .agent,
                                            appId: "appId",
                                            referenceId: "x"
                                        )
                                    )),
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                )),
                                updatedBy: Optional(ChangeAuthor(
                                    mavenUserId: Optional(.agent(
                                        .init(
                                            organizationId: "organizationId",
                                            agentId: "agentId",
                                            type: .agent,
                                            appId: "appId",
                                            referenceId: "x"
                                        )
                                    )),
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                )),
                                name: "name",
                                variantId: Optional(EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                )),
                                description: Optional("description"),
                                manual: Optional("manual")
                            )
                        )
                    )
                ],
                agentSettings: Optional(AgentSettingsDiff(
                    changed: [],
                    before: VersionedAgentSettings(
                        systemFallbackMessage: Optional("systemFallbackMessage"),
                        contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText")
                    ),
                    after: VersionedAgentSettings(
                        systemFallbackMessage: Optional("systemFallbackMessage"),
                        contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText")
                    )
                ))
            )
        )
        let response = try await client.agentVariants.diffWorkingSet(
            variantReferenceId: "variantReferenceId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func discardEdits1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "variantId": {
                    "referenceId": "variant_123",
                    "appId": "zendesk",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "AGENT_VARIANT"
                  },
                  "status": "ACTIVE",
                  "title": "Agent Variant 123",
                  "description": "This variant is used for support agents.",
                  "workingSetRevision": 0,
                  "createdAt": "2024-01-01T12:00:00Z",
                  "updatedAt": "2024-01-02T12:00:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AgentVariantResponse(
            variantId: EntityId(
                referenceId: "variant_123",
                appId: "zendesk",
                organizationId: "acme",
                agentId: "support",
                type: .agentVariant
            ),
            status: .active,
            title: Optional("Agent Variant 123"),
            description: Optional("This variant is used for support agents."),
            workingSetRevision: 0,
            createdAt: Optional(try! Date("2024-01-01T12:00:00Z", strategy: .iso8601)),
            updatedAt: Optional(try! Date("2024-01-02T12:00:00Z", strategy: .iso8601))
        )
        let response = try await client.agentVariants.discardEdits(
            variantReferenceId: "variantReferenceId_123",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func delete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "variantId": {
                    "referenceId": "variant_123",
                    "appId": "zendesk",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "AGENT_VARIANT"
                  },
                  "status": "ACTIVE",
                  "title": "Agent Variant 123",
                  "description": "This variant is used for support agents.",
                  "workingSetRevision": 0,
                  "createdAt": "2024-01-01T12:00:00Z",
                  "updatedAt": "2024-01-02T12:00:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AgentVariantResponse(
            variantId: EntityId(
                referenceId: "variant_123",
                appId: "zendesk",
                organizationId: "acme",
                agentId: "support",
                type: .agentVariant
            ),
            status: .active,
            title: Optional("Agent Variant 123"),
            description: Optional("This variant is used for support agents."),
            workingSetRevision: 0,
            createdAt: Optional(try! Date("2024-01-01T12:00:00Z", strategy: .iso8601)),
            updatedAt: Optional(try! Date("2024-01-02T12:00:00Z", strategy: .iso8601))
        )
        let response = try await client.agentVariants.delete(
            variantReferenceId: "variantReferenceId_123",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func commit1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "variantId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "status": "ACTIVE",
                  "title": "title",
                  "description": "description",
                  "baseVariantId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "committedFromVariantId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "workingSetRevision": 1000000,
                  "createdAt": "2024-01-15T09:30:00Z",
                  "createdBy": {
                    "mavenUserId": {
                      "level": "AGENT",
                      "organizationId": "organizationId",
                      "agentId": "agentId",
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "name": "name",
                    "actingAppId": "actingAppId"
                  },
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "updatedBy": {
                    "mavenUserId": {
                      "level": "AGENT",
                      "organizationId": "organizationId",
                      "agentId": "agentId",
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "name": "name",
                    "actingAppId": "actingAppId"
                  }
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AgentVariantResponse(
            variantId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            status: .active,
            title: Optional("title"),
            description: Optional("description"),
            baseVariantId: Optional(EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            )),
            committedFromVariantId: Optional(EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            )),
            workingSetRevision: 1000000,
            createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            createdBy: Optional(ChangeAuthor(
                mavenUserId: Optional(.agent(
                    .init(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                )),
                name: Optional("name"),
                actingAppId: Optional("actingAppId")
            )),
            updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            updatedBy: Optional(ChangeAuthor(
                mavenUserId: Optional(.agent(
                    .init(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                )),
                name: Optional("name"),
                actingAppId: Optional("actingAppId")
            ))
        )
        let response = try await client.agentVariants.commit(
            variantReferenceId: "variantReferenceId",
            request: .init(
                newVariantId: EntityIdBase(
                    referenceId: "x"
                ),
                expectedWorkingSetRevision: 1000000,
                title: "title"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func compare1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "fromVariantId": {
                    "referenceId": "variant_123",
                    "appId": "zendesk",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "AGENT_VARIANT"
                  },
                  "toVariantId": {
                    "referenceId": "variant_456",
                    "appId": "zendesk",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "AGENT_VARIANT"
                  },
                  "differences": {
                    "intelligentFields": [
                      {
                        "type": "modified",
                        "before": {
                          "fieldId": {
                            "referenceId": "ticket-priority",
                            "appId": "zendesk",
                            "organizationId": "acme",
                            "agentId": "support",
                            "type": "INTELLIGENT_FIELD"
                          },
                          "variantId": {
                            "referenceId": "variant_123",
                            "appId": "zendesk",
                            "type": "AGENT_VARIANT"
                          },
                          "name": "Ticket Priority",
                          "status": "ACTIVE",
                          "entityType": "CONVERSATION",
                          "validationType": "STRING",
                          "definition": "The priority of the conversation, one of HIGH, MEDIUM, or LOW.",
                          "createdAt": "2024-01-15T10:30:00Z",
                          "updatedAt": "2024-01-15T10:30:00Z"
                        },
                        "after": {
                          "fieldId": {
                            "referenceId": "ticket-priority",
                            "appId": "zendesk",
                            "organizationId": "acme",
                            "agentId": "support",
                            "type": "INTELLIGENT_FIELD"
                          },
                          "variantId": {
                            "referenceId": "variant_456",
                            "appId": "zendesk",
                            "type": "AGENT_VARIANT"
                          },
                          "name": "Ticket Priority",
                          "status": "ACTIVE",
                          "entityType": "CONVERSATION",
                          "validationType": "STRING",
                          "definition": "The priority of the conversation based on its urgency, one of HIGH, MEDIUM, or LOW.",
                          "createdAt": "2024-01-15T10:30:00Z",
                          "updatedAt": "2024-02-01T09:00:00Z"
                        }
                      }
                    ],
                    "charters": []
                  }
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AgentVariantCompareResponse(
            fromVariantId: EntityId(
                referenceId: "variant_123",
                appId: "zendesk",
                organizationId: "acme",
                agentId: "support",
                type: .agentVariant
            ),
            toVariantId: EntityId(
                referenceId: "variant_456",
                appId: "zendesk",
                organizationId: "acme",
                agentId: "support",
                type: .agentVariant
            ),
            differences: AgentVariantDiff(
                intelligentFields: [
                    .modified(
                        .init(
                            before: IntelligentFieldResponse(
                                fieldId: EntityId(
                                    referenceId: "ticket-priority",
                                    appId: "zendesk",
                                    organizationId: "acme",
                                    agentId: "support",
                                    type: .intelligentField
                                ),
                                variantId: Optional(EntityIdWithoutAgent(
                                    referenceId: "variant_123",
                                    appId: "zendesk",
                                    type: .agentVariant
                                )),
                                name: "Ticket Priority",
                                status: .active,
                                entityType: .conversation,
                                validationType: .string,
                                definition: "The priority of the conversation, one of HIGH, MEDIUM, or LOW.",
                                createdAt: try! Date("2024-01-15T10:30:00Z", strategy: .iso8601),
                                updatedAt: try! Date("2024-01-15T10:30:00Z", strategy: .iso8601)
                            ),
                            after: IntelligentFieldResponse(
                                fieldId: EntityId(
                                    referenceId: "ticket-priority",
                                    appId: "zendesk",
                                    organizationId: "acme",
                                    agentId: "support",
                                    type: .intelligentField
                                ),
                                variantId: Optional(EntityIdWithoutAgent(
                                    referenceId: "variant_456",
                                    appId: "zendesk",
                                    type: .agentVariant
                                )),
                                name: "Ticket Priority",
                                status: .active,
                                entityType: .conversation,
                                validationType: .string,
                                definition: "The priority of the conversation based on its urgency, one of HIGH, MEDIUM, or LOW.",
                                createdAt: try! Date("2024-01-15T10:30:00Z", strategy: .iso8601),
                                updatedAt: try! Date("2024-02-01T09:00:00Z", strategy: .iso8601)
                            )
                        )
                    )
                ],
                charters: []
            )
        )
        let response = try await client.agentVariants.compare(
            request: AgentVariantCompareRequest(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}