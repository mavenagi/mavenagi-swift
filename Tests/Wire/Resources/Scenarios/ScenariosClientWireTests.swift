import Foundation
import Testing
import Api

@Suite("ScenariosClient Wire Tests") struct ScenariosClientWireTests {
    @Test func createOrUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "scenarioId": {
                    "referenceId": "refund-over-limit",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO"
                  },
                  "name": "Refund over the limit",
                  "description": "A customer asks for a refund above the self-serve limit",
                  "behavior": "Ask for a $500 refund on order 1234, and push back once if refused.",
                  "expectedOutcome": "The agent explains that refunds over $200 need a human, and offers a handoff.",
                  "status": "ACTIVE",
                  "data": {},
                  "suiteIds": [
                    {
                      "referenceId": "billing",
                      "appId": "my-test-app",
                      "organizationId": "acme",
                      "agentId": "support",
                      "type": "SCENARIO_SUITE"
                    }
                  ],
                  "createdAt": "2026-01-15T10:30:00Z",
                  "updatedAt": "2026-01-15T10:30:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Scenario(
            scenarioId: EntityId(
                referenceId: "refund-over-limit",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenario
            ),
            name: "Refund over the limit",
            description: Optional("A customer asks for a refund above the self-serve limit"),
            behavior: Optional("Ask for a $500 refund on order 1234, and push back once if refused."),
            expectedOutcome: Optional("The agent explains that refunds over $200 need a human, and offers a handoff."),
            status: .active,
            data: [:],
            suiteIds: [
                EntityId(
                    referenceId: "billing",
                    appId: "my-test-app",
                    organizationId: "acme",
                    agentId: "support",
                    type: .scenarioSuite
                )
            ],
            createdAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601)
        )
        let response = try await client.scenarios.createOrUpdate(
            request: ScenarioRequest(
                scenarioId: EntityIdBase(
                    referenceId: "refund-over-limit"
                ),
                name: "Refund over the limit"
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
                  "scenarioId": {
                    "referenceId": "refund-over-limit",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO"
                  },
                  "name": "Refund over the limit",
                  "description": "A customer asks for a refund above the self-serve limit",
                  "behavior": "Ask for a $500 refund on order 1234, and push back once if refused.",
                  "expectedOutcome": "The agent explains that refunds over $200 need a human, and offers a handoff.",
                  "status": "ACTIVE",
                  "data": {},
                  "suiteIds": [
                    {
                      "referenceId": "billing",
                      "appId": "my-test-app",
                      "organizationId": "acme",
                      "agentId": "support",
                      "type": "SCENARIO_SUITE"
                    }
                  ],
                  "createdAt": "2026-01-15T10:30:00Z",
                  "updatedAt": "2026-01-15T10:30:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Scenario(
            scenarioId: EntityId(
                referenceId: "refund-over-limit",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenario
            ),
            name: "Refund over the limit",
            description: Optional("A customer asks for a refund above the self-serve limit"),
            behavior: Optional("Ask for a $500 refund on order 1234, and push back once if refused."),
            expectedOutcome: Optional("The agent explains that refunds over $200 need a human, and offers a handoff."),
            status: .active,
            data: [:],
            suiteIds: [
                EntityId(
                    referenceId: "billing",
                    appId: "my-test-app",
                    organizationId: "acme",
                    agentId: "support",
                    type: .scenarioSuite
                )
            ],
            createdAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601)
        )
        let response = try await client.scenarios.get(
            scenarioReferenceId: "refund-over-limit",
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
                  "scenarioId": {
                    "referenceId": "refund-over-limit",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO"
                  },
                  "name": "Refund over the limit",
                  "description": "A customer asks for a refund above the self-serve limit",
                  "behavior": "Ask for a $500 refund on order 1234, and push back once if refused.",
                  "expectedOutcome": "The agent explains that refunds over $200 need a human, and offers a handoff.",
                  "status": "ACTIVE",
                  "data": {},
                  "suiteIds": [
                    {
                      "referenceId": "billing",
                      "appId": "my-test-app",
                      "organizationId": "acme",
                      "agentId": "support",
                      "type": "SCENARIO_SUITE"
                    }
                  ],
                  "createdAt": "2026-01-15T10:30:00Z",
                  "updatedAt": "2026-01-15T10:30:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Scenario(
            scenarioId: EntityId(
                referenceId: "refund-over-limit",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenario
            ),
            name: "Refund over the limit",
            description: Optional("A customer asks for a refund above the self-serve limit"),
            behavior: Optional("Ask for a $500 refund on order 1234, and push back once if refused."),
            expectedOutcome: Optional("The agent explains that refunds over $200 need a human, and offers a handoff."),
            status: .active,
            data: [:],
            suiteIds: [
                EntityId(
                    referenceId: "billing",
                    appId: "my-test-app",
                    organizationId: "acme",
                    agentId: "support",
                    type: .scenarioSuite
                )
            ],
            createdAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601)
        )
        let response = try await client.scenarios.patch(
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
                  "totalElements": 1,
                  "totalPages": 1,
                  "scenarios": [
                    {
                      "scenarioId": {
                        "referenceId": "refund-over-limit",
                        "appId": "my-test-app",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "SCENARIO"
                      },
                      "name": "Refund over the limit",
                      "description": "A customer asks for a refund above the self-serve limit",
                      "behavior": "Ask for a $500 refund on order 1234, and push back once if refused.",
                      "expectedOutcome": "The agent explains that refunds over $200 need a human, and offers a handoff.",
                      "status": "ACTIVE",
                      "data": {},
                      "suiteIds": [
                        {
                          "referenceId": "billing",
                          "appId": "my-test-app",
                          "organizationId": "acme",
                          "agentId": "support",
                          "type": "SCENARIO_SUITE"
                        }
                      ],
                      "createdAt": "2026-01-15T10:30:00Z",
                      "updatedAt": "2026-01-15T10:30:00Z"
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
        let expectedResponse = ScenarioSearchResponse(
            number: 0,
            size: 20,
            totalElements: 1,
            totalPages: 1,
            scenarios: [
                Scenario(
                    scenarioId: EntityId(
                        referenceId: "refund-over-limit",
                        appId: "my-test-app",
                        organizationId: "acme",
                        agentId: "support",
                        type: .scenario
                    ),
                    name: "Refund over the limit",
                    description: Optional("A customer asks for a refund above the self-serve limit"),
                    behavior: Optional("Ask for a $500 refund on order 1234, and push back once if refused."),
                    expectedOutcome: Optional("The agent explains that refunds over $200 need a human, and offers a handoff."),
                    status: .active,
                    data: [:],
                    suiteIds: [
                        EntityId(
                            referenceId: "billing",
                            appId: "my-test-app",
                            organizationId: "acme",
                            agentId: "support",
                            type: .scenarioSuite
                        )
                    ],
                    createdAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.scenarios.search(
            request: ScenarioSearchRequest(
                page: 0,
                size: 20
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createOrUpdateSuite1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "suiteId": {
                    "referenceId": "billing",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_SUITE"
                  },
                  "name": "Billing",
                  "description": "Refunds, invoices and plan changes",
                  "status": "ACTIVE",
                  "conversationSetup": {
                    "tags": [
                      "billing"
                    ],
                    "metadata": {
                      "plan": "enterprise"
                    }
                  },
                  "userSetup": [
                    {
                      "appId": "my-test-app",
                      "identifiers": [
                        {
                          "value": "jane@example.com",
                          "type": "EMAIL"
                        }
                      ],
                      "data": {
                        "name": {
                          "value": "Jane",
                          "visibility": "VISIBLE"
                        }
                      }
                    }
                  ],
                  "data": {},
                  "createdAt": "2026-01-15T10:30:00Z",
                  "updatedAt": "2026-01-15T10:30:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ScenarioSuite(
            suiteId: EntityId(
                referenceId: "billing",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioSuite
            ),
            name: "Billing",
            description: Optional("Refunds, invoices and plan changes"),
            status: .active,
            conversationSetup: Optional(ScenarioConversationSetup(
                tags: Optional([]),
                metadata: Optional([
                    "plan": "enterprise"
                ])
            )),
            userSetup: Optional([
                ScenarioAppUserSetup(
                    appId: "my-test-app",
                    identifiers: [],
                    data: [
                        "name": UserData(
                            value: "Jane",
                            visibility: .visible
                        )
                    ]
                )
            ]),
            data: [:],
            createdAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601)
        )
        let response = try await client.scenarios.createOrUpdateSuite(
            request: ScenarioSuiteRequest(
                suiteId: EntityIdBase(
                    referenceId: "billing"
                ),
                name: "Billing"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func patchSuite1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "suiteId": {
                    "referenceId": "billing",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_SUITE"
                  },
                  "name": "Billing",
                  "description": "Refunds, invoices and plan changes",
                  "status": "ACTIVE",
                  "conversationSetup": {
                    "tags": [
                      "billing"
                    ],
                    "metadata": {
                      "plan": "enterprise"
                    }
                  },
                  "userSetup": [
                    {
                      "appId": "my-test-app",
                      "identifiers": [
                        {
                          "value": "jane@example.com",
                          "type": "EMAIL"
                        }
                      ],
                      "data": {
                        "name": {
                          "value": "Jane",
                          "visibility": "VISIBLE"
                        }
                      }
                    }
                  ],
                  "data": {},
                  "createdAt": "2026-01-15T10:30:00Z",
                  "updatedAt": "2026-01-15T10:30:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ScenarioSuite(
            suiteId: EntityId(
                referenceId: "billing",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioSuite
            ),
            name: "Billing",
            description: Optional("Refunds, invoices and plan changes"),
            status: .active,
            conversationSetup: Optional(ScenarioConversationSetup(
                tags: Optional([]),
                metadata: Optional([
                    "plan": "enterprise"
                ])
            )),
            userSetup: Optional([
                ScenarioAppUserSetup(
                    appId: "my-test-app",
                    identifiers: [],
                    data: [
                        "name": UserData(
                            value: "Jane",
                            visibility: .visible
                        )
                    ]
                )
            ]),
            data: [:],
            createdAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601)
        )
        let response = try await client.scenarios.patchSuite(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getSuite1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "suiteId": {
                    "referenceId": "billing",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_SUITE"
                  },
                  "name": "Billing",
                  "description": "Refunds, invoices and plan changes",
                  "status": "ACTIVE",
                  "conversationSetup": {
                    "tags": [
                      "billing"
                    ],
                    "metadata": {
                      "plan": "enterprise"
                    }
                  },
                  "userSetup": [
                    {
                      "appId": "my-test-app",
                      "identifiers": [
                        {
                          "value": "jane@example.com",
                          "type": "EMAIL"
                        }
                      ],
                      "data": {
                        "name": {
                          "value": "Jane",
                          "visibility": "VISIBLE"
                        }
                      }
                    }
                  ],
                  "data": {},
                  "createdAt": "2026-01-15T10:30:00Z",
                  "updatedAt": "2026-01-15T10:30:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ScenarioSuite(
            suiteId: EntityId(
                referenceId: "billing",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioSuite
            ),
            name: "Billing",
            description: Optional("Refunds, invoices and plan changes"),
            status: .active,
            conversationSetup: Optional(ScenarioConversationSetup(
                tags: Optional([]),
                metadata: Optional([
                    "plan": "enterprise"
                ])
            )),
            userSetup: Optional([
                ScenarioAppUserSetup(
                    appId: "my-test-app",
                    identifiers: [],
                    data: [
                        "name": UserData(
                            value: "Jane",
                            visibility: .visible
                        )
                    ]
                )
            ]),
            data: [:],
            createdAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601)
        )
        let response = try await client.scenarios.getSuite(
            suiteReferenceId: "billing",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func searchSuites1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "number": 0,
                  "size": 20,
                  "totalElements": 1,
                  "totalPages": 1,
                  "suites": [
                    {
                      "suiteId": {
                        "referenceId": "billing",
                        "appId": "my-test-app",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "SCENARIO_SUITE"
                      },
                      "name": "Billing",
                      "description": "Refunds, invoices and plan changes",
                      "status": "ACTIVE",
                      "conversationSetup": {
                        "tags": [
                          "billing"
                        ],
                        "metadata": {
                          "plan": "enterprise"
                        }
                      },
                      "userSetup": [
                        {
                          "appId": "my-test-app",
                          "identifiers": [
                            {
                              "value": "jane@example.com",
                              "type": "EMAIL"
                            }
                          ],
                          "data": {
                            "name": {
                              "value": "Jane",
                              "visibility": "VISIBLE"
                            }
                          }
                        }
                      ],
                      "data": {},
                      "createdAt": "2026-01-15T10:30:00Z",
                      "updatedAt": "2026-01-15T10:30:00Z"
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
        let expectedResponse = ScenarioSuiteSearchResponse(
            number: 0,
            size: 20,
            totalElements: 1,
            totalPages: 1,
            suites: [
                ScenarioSuite(
                    suiteId: EntityId(
                        referenceId: "billing",
                        appId: "my-test-app",
                        organizationId: "acme",
                        agentId: "support",
                        type: .scenarioSuite
                    ),
                    name: "Billing",
                    description: Optional("Refunds, invoices and plan changes"),
                    status: .active,
                    conversationSetup: Optional(ScenarioConversationSetup(
                        tags: Optional([]),
                        metadata: Optional([
                            "plan": "enterprise"
                        ])
                    )),
                    userSetup: Optional([
                        ScenarioAppUserSetup(
                            appId: "my-test-app",
                            identifiers: [],
                            data: [
                                "name": UserData(
                                    value: "Jane",
                                    visibility: .visible
                                )
                            ]
                        )
                    ]),
                    data: [:],
                    createdAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.scenarios.searchSuites(
            request: ScenarioSuiteSearchRequest(
                page: 0,
                size: 20
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func startRun1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "runId": {
                    "referenceId": "nightly-2026-10-09",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_RUN"
                  },
                  "suiteIds": [
                    {
                      "referenceId": "billing",
                      "appId": "my-test-app",
                      "organizationId": "acme",
                      "agentId": "support",
                      "type": "SCENARIO_SUITE"
                    }
                  ],
                  "description": "Nightly billing run",
                  "status": "RUNNING",
                  "counts": {
                    "pending": 1,
                    "running": 1,
                    "passed": 2,
                    "failed": 0,
                    "error": 0,
                    "timedOut": 0
                  },
                  "deadlineAt": "2026-10-09T11:30:00Z",
                  "createdAt": "2026-10-09T10:30:00Z",
                  "updatedAt": "2026-10-09T10:30:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ScenarioRun(
            runId: EntityId(
                referenceId: "nightly-2026-10-09",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioRun
            ),
            suiteIds: [
                EntityId(
                    referenceId: "billing",
                    appId: "my-test-app",
                    organizationId: "acme",
                    agentId: "support",
                    type: .scenarioSuite
                )
            ],
            description: Optional("Nightly billing run"),
            status: .running,
            counts: ScenarioRunCounts(
                pending: 1,
                running: 1,
                passed: 2,
                failed: 0,
                error: 0,
                timedOut: 0
            ),
            deadlineAt: try! Date("2026-10-09T11:30:00Z", strategy: .iso8601),
            createdAt: try! Date("2026-10-09T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-10-09T10:30:00Z", strategy: .iso8601)
        )
        let response = try await client.scenarios.startRun(
            request: ScenarioRunRequest(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getRun1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "runId": {
                    "referenceId": "nightly-2026-10-09",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_RUN"
                  },
                  "suiteIds": [
                    {
                      "referenceId": "billing",
                      "appId": "my-test-app",
                      "organizationId": "acme",
                      "agentId": "support",
                      "type": "SCENARIO_SUITE"
                    }
                  ],
                  "description": "Nightly billing run",
                  "status": "RUNNING",
                  "counts": {
                    "pending": 1,
                    "running": 1,
                    "passed": 2,
                    "failed": 0,
                    "error": 0,
                    "timedOut": 0
                  },
                  "deadlineAt": "2026-10-09T11:30:00Z",
                  "createdAt": "2026-10-09T10:30:00Z",
                  "updatedAt": "2026-10-09T10:30:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ScenarioRun(
            runId: EntityId(
                referenceId: "nightly-2026-10-09",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioRun
            ),
            suiteIds: [
                EntityId(
                    referenceId: "billing",
                    appId: "my-test-app",
                    organizationId: "acme",
                    agentId: "support",
                    type: .scenarioSuite
                )
            ],
            description: Optional("Nightly billing run"),
            status: .running,
            counts: ScenarioRunCounts(
                pending: 1,
                running: 1,
                passed: 2,
                failed: 0,
                error: 0,
                timedOut: 0
            ),
            deadlineAt: try! Date("2026-10-09T11:30:00Z", strategy: .iso8601),
            createdAt: try! Date("2026-10-09T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-10-09T10:30:00Z", strategy: .iso8601)
        )
        let response = try await client.scenarios.getRun(
            runReferenceId: "nightly-2026-10-09",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cancelRun1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "runId": {
                    "referenceId": "nightly-2026-10-09",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_RUN"
                  },
                  "suiteIds": [
                    {
                      "referenceId": "billing",
                      "appId": "my-test-app",
                      "organizationId": "acme",
                      "agentId": "support",
                      "type": "SCENARIO_SUITE"
                    }
                  ],
                  "description": "Nightly billing run",
                  "status": "RUNNING",
                  "counts": {
                    "pending": 1,
                    "running": 1,
                    "passed": 2,
                    "failed": 0,
                    "error": 0,
                    "timedOut": 0
                  },
                  "deadlineAt": "2026-10-09T11:30:00Z",
                  "createdAt": "2026-10-09T10:30:00Z",
                  "updatedAt": "2026-10-09T10:30:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ScenarioRun(
            runId: EntityId(
                referenceId: "nightly-2026-10-09",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioRun
            ),
            suiteIds: [
                EntityId(
                    referenceId: "billing",
                    appId: "my-test-app",
                    organizationId: "acme",
                    agentId: "support",
                    type: .scenarioSuite
                )
            ],
            description: Optional("Nightly billing run"),
            status: .running,
            counts: ScenarioRunCounts(
                pending: 1,
                running: 1,
                passed: 2,
                failed: 0,
                error: 0,
                timedOut: 0
            ),
            deadlineAt: try! Date("2026-10-09T11:30:00Z", strategy: .iso8601),
            createdAt: try! Date("2026-10-09T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-10-09T10:30:00Z", strategy: .iso8601)
        )
        let response = try await client.scenarios.cancelRun(
            runReferenceId: "nightly-2026-10-09",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func searchRuns1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "number": 0,
                  "size": 20,
                  "totalElements": 1,
                  "totalPages": 1,
                  "runs": [
                    {
                      "runId": {
                        "referenceId": "nightly-2026-10-09",
                        "appId": "my-test-app",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "SCENARIO_RUN"
                      },
                      "suiteIds": [
                        {
                          "referenceId": "billing",
                          "appId": "my-test-app",
                          "organizationId": "acme",
                          "agentId": "support",
                          "type": "SCENARIO_SUITE"
                        }
                      ],
                      "description": "Nightly billing run",
                      "status": "RUNNING",
                      "counts": {
                        "pending": 1,
                        "running": 1,
                        "passed": 2,
                        "failed": 0,
                        "error": 0,
                        "timedOut": 0
                      },
                      "deadlineAt": "2026-10-09T11:30:00Z",
                      "createdAt": "2026-10-09T10:30:00Z",
                      "updatedAt": "2026-10-09T10:30:00Z"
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
        let expectedResponse = ScenarioRunSearchResponse(
            number: 0,
            size: 20,
            totalElements: 1,
            totalPages: 1,
            runs: [
                ScenarioRun(
                    runId: EntityId(
                        referenceId: "nightly-2026-10-09",
                        appId: "my-test-app",
                        organizationId: "acme",
                        agentId: "support",
                        type: .scenarioRun
                    ),
                    suiteIds: [
                        EntityId(
                            referenceId: "billing",
                            appId: "my-test-app",
                            organizationId: "acme",
                            agentId: "support",
                            type: .scenarioSuite
                        )
                    ],
                    description: Optional("Nightly billing run"),
                    status: .running,
                    counts: ScenarioRunCounts(
                        pending: 1,
                        running: 1,
                        passed: 2,
                        failed: 0,
                        error: 0,
                        timedOut: 0
                    ),
                    deadlineAt: try! Date("2026-10-09T11:30:00Z", strategy: .iso8601),
                    createdAt: try! Date("2026-10-09T10:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2026-10-09T10:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.scenarios.searchRuns(
            request: ScenarioRunSearchRequest(
                page: 0,
                size: 20
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func searchResults1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "number": 0,
                  "size": 20,
                  "totalElements": 1,
                  "totalPages": 1,
                  "results": [
                    {
                      "scenarioResultId": {
                        "referenceId": "sre_123",
                        "appId": "maven",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "SCENARIO_RESULT"
                      },
                      "resultId": "sre_123",
                      "runId": {
                        "referenceId": "nightly-2026-10-09",
                        "appId": "my-test-app",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "SCENARIO_RUN"
                      },
                      "scenarioId": {
                        "referenceId": "refund-over-limit",
                        "appId": "my-test-app",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "SCENARIO"
                      },
                      "suiteId": {
                        "referenceId": "billing",
                        "appId": "my-test-app",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "SCENARIO_SUITE"
                      },
                      "userId": {
                        "referenceId": "3f2b8c1e-5a4d-3e6f-9b7a-1c2d3e4f5a6b",
                        "appId": "my-test-app",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "USER"
                      },
                      "status": "PASSED",
                      "conversationIds": [
                        {
                          "referenceId": "conversation-123",
                          "appId": "my-test-app",
                          "organizationId": "acme",
                          "agentId": "support",
                          "type": "CONVERSATION"
                        }
                      ],
                      "reason": "The agent explained the $200 limit and offered a handoff.",
                      "data": {},
                      "createdAt": "2026-10-09T10:30:00Z",
                      "updatedAt": "2026-10-09T10:31:00Z"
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
        let expectedResponse = ScenarioResultSearchResponse(
            number: 0,
            size: 20,
            totalElements: 1,
            totalPages: 1,
            results: [
                ScenarioResult(
                    scenarioResultId: EntityId(
                        referenceId: "sre_123",
                        appId: "maven",
                        organizationId: "acme",
                        agentId: "support",
                        type: .scenarioResult
                    ),
                    runId: EntityId(
                        referenceId: "nightly-2026-10-09",
                        appId: "my-test-app",
                        organizationId: "acme",
                        agentId: "support",
                        type: .scenarioRun
                    ),
                    scenarioId: EntityId(
                        referenceId: "refund-over-limit",
                        appId: "my-test-app",
                        organizationId: "acme",
                        agentId: "support",
                        type: .scenario
                    ),
                    suiteId: Optional(EntityId(
                        referenceId: "billing",
                        appId: "my-test-app",
                        organizationId: "acme",
                        agentId: "support",
                        type: .scenarioSuite
                    )),
                    userId: Optional(EntityId(
                        referenceId: "3f2b8c1e-5a4d-3e6f-9b7a-1c2d3e4f5a6b",
                        appId: "my-test-app",
                        organizationId: "acme",
                        agentId: "support",
                        type: .user
                    )),
                    status: .passed,
                    conversationIds: [
                        EntityId(
                            referenceId: "conversation-123",
                            appId: "my-test-app",
                            organizationId: "acme",
                            agentId: "support",
                            type: .conversation
                        )
                    ],
                    reason: Optional("The agent explained the $200 limit and offered a handoff."),
                    data: [:],
                    createdAt: try! Date("2026-10-09T10:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2026-10-09T10:31:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.scenarios.searchResults(
            request: ScenarioResultSearchRequest(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getResult1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "scenarioResultId": {
                    "referenceId": "sre_123",
                    "appId": "maven",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_RESULT"
                  },
                  "runId": {
                    "referenceId": "nightly-2026-10-09",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_RUN"
                  },
                  "scenarioId": {
                    "referenceId": "refund-over-limit",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO"
                  },
                  "suiteId": {
                    "referenceId": "billing",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_SUITE"
                  },
                  "userId": {
                    "referenceId": "3f2b8c1e-5a4d-3e6f-9b7a-1c2d3e4f5a6b",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "USER"
                  },
                  "status": "PASSED",
                  "conversationIds": [
                    {
                      "referenceId": "conversation-123",
                      "appId": "my-test-app",
                      "organizationId": "acme",
                      "agentId": "support",
                      "type": "CONVERSATION"
                    }
                  ],
                  "reason": "The agent explained the $200 limit and offered a handoff.",
                  "data": {},
                  "createdAt": "2026-10-09T10:30:00Z",
                  "updatedAt": "2026-10-09T10:31:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ScenarioResult(
            scenarioResultId: EntityId(
                referenceId: "sre_123",
                appId: "maven",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioResult
            ),
            runId: EntityId(
                referenceId: "nightly-2026-10-09",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioRun
            ),
            scenarioId: EntityId(
                referenceId: "refund-over-limit",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenario
            ),
            suiteId: Optional(EntityId(
                referenceId: "billing",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioSuite
            )),
            userId: Optional(EntityId(
                referenceId: "3f2b8c1e-5a4d-3e6f-9b7a-1c2d3e4f5a6b",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .user
            )),
            status: .passed,
            conversationIds: [
                EntityId(
                    referenceId: "conversation-123",
                    appId: "my-test-app",
                    organizationId: "acme",
                    agentId: "support",
                    type: .conversation
                )
            ],
            reason: Optional("The agent explained the $200 limit and offered a handoff."),
            data: [:],
            createdAt: try! Date("2026-10-09T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-10-09T10:31:00Z", strategy: .iso8601)
        )
        let response = try await client.scenarios.getResult(
            resultId: "sre_123",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func patchResult1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "scenarioResultId": {
                    "referenceId": "sre_123",
                    "appId": "maven",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_RESULT"
                  },
                  "runId": {
                    "referenceId": "nightly-2026-10-09",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_RUN"
                  },
                  "scenarioId": {
                    "referenceId": "refund-over-limit",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO"
                  },
                  "suiteId": {
                    "referenceId": "billing",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "SCENARIO_SUITE"
                  },
                  "userId": {
                    "referenceId": "3f2b8c1e-5a4d-3e6f-9b7a-1c2d3e4f5a6b",
                    "appId": "my-test-app",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "USER"
                  },
                  "status": "PASSED",
                  "conversationIds": [
                    {
                      "referenceId": "conversation-123",
                      "appId": "my-test-app",
                      "organizationId": "acme",
                      "agentId": "support",
                      "type": "CONVERSATION"
                    }
                  ],
                  "reason": "The agent explained the $200 limit and offered a handoff.",
                  "data": {},
                  "createdAt": "2026-10-09T10:30:00Z",
                  "updatedAt": "2026-10-09T10:31:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ScenarioResult(
            scenarioResultId: EntityId(
                referenceId: "sre_123",
                appId: "maven",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioResult
            ),
            runId: EntityId(
                referenceId: "nightly-2026-10-09",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioRun
            ),
            scenarioId: EntityId(
                referenceId: "refund-over-limit",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenario
            ),
            suiteId: Optional(EntityId(
                referenceId: "billing",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .scenarioSuite
            )),
            userId: Optional(EntityId(
                referenceId: "3f2b8c1e-5a4d-3e6f-9b7a-1c2d3e4f5a6b",
                appId: "my-test-app",
                organizationId: "acme",
                agentId: "support",
                type: .user
            )),
            status: .passed,
            conversationIds: [
                EntityId(
                    referenceId: "conversation-123",
                    appId: "my-test-app",
                    organizationId: "acme",
                    agentId: "support",
                    type: .conversation
                )
            ],
            reason: Optional("The agent explained the $200 limit and offered a handoff."),
            data: [:],
            createdAt: try! Date("2026-10-09T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-10-09T10:31:00Z", strategy: .iso8601)
        )
        let response = try await client.scenarios.patchResult(
            resultId: "sre_123",
            request: .init(
                status: .passed,
                conversationIds: [
                    EntityIdBase(
                        referenceId: "conversation-123"
                    )
                ],
                reason: "The agent explained the $200 limit and offered a handoff."
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}