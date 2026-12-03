import Foundation
import Testing
import Api

@Suite("TriggersClient Wire Tests") struct TriggersClientWireTests {
    @Test func search1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "triggers": [
                    {
                      "triggerId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "enabled": true,
                      "functionBinding": {
                        "functionId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "versionId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        }
                      },
                      "nextFireAt": "2024-01-15T09:30:00Z",
                      "timingActive": true,
                      "type": "CONVERSATION_CREATED",
                      "condition": {
                        "eventConditionType": "userEventName",
                        "operator": "IN",
                        "names": [
                          "BUTTON_CLICKED",
                          "BUTTON_CLICKED"
                        ]
                      },
                      "schedule": {
                        "spec": {
                          "scheduleType": "interval",
                          "every": "DAY",
                          "at": "at",
                          "timezone": "timezone",
                          "day": "MONDAY"
                        },
                        "endAt": "2024-01-15T09:30:00Z",
                        "maxFires": 1
                      },
                      "wait": {
                        "waitType": "delay",
                        "per": "AGENT",
                        "after": {
                          "value": 1,
                          "unit": "MINUTES"
                        }
                      },
                      "rateLimit": {
                        "max": 1,
                        "window": {
                          "value": 1,
                          "unit": "MINUTES"
                        },
                        "per": "AGENT"
                      },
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
                    },
                    {
                      "triggerId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "enabled": true,
                      "functionBinding": {
                        "functionId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "versionId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        }
                      },
                      "nextFireAt": "2024-01-15T09:30:00Z",
                      "timingActive": true,
                      "type": "CONVERSATION_CREATED",
                      "condition": {
                        "eventConditionType": "userEventName",
                        "operator": "IN",
                        "names": [
                          "BUTTON_CLICKED",
                          "BUTTON_CLICKED"
                        ]
                      },
                      "schedule": {
                        "spec": {
                          "scheduleType": "interval",
                          "every": "DAY",
                          "at": "at",
                          "timezone": "timezone",
                          "day": "MONDAY"
                        },
                        "endAt": "2024-01-15T09:30:00Z",
                        "maxFires": 1
                      },
                      "wait": {
                        "waitType": "delay",
                        "per": "AGENT",
                        "after": {
                          "value": 1,
                          "unit": "MINUTES"
                        }
                      },
                      "rateLimit": {
                        "max": 1,
                        "window": {
                          "value": 1,
                          "unit": "MINUTES"
                        },
                        "per": "AGENT"
                      },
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
        let expectedResponse = EventTriggersSearchResponse(
            triggers: [
                EventTriggerResponse(
                    triggerId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    enabled: true,
                    functionBinding: Optional(FunctionVersionBinding(
                        functionId: EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        versionId: EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        )
                    )),
                    nextFireAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    timingActive: Optional(true),
                    type: .conversationCreated,
                    condition: Optional(.userEventName(
                        .init(
                            operator: .in,
                            names: [
                                .buttonClicked,
                                .buttonClicked
                            ]
                        )
                    )),
                    schedule: Optional(TriggerSchedule(
                        spec: .interval(
                            .init(
                                every: .day,
                                at: Optional("at"),
                                timezone: Optional("timezone"),
                                day: Optional(.monday)
                            )
                        ),
                        endAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        maxFires: Optional(1)
                    )),
                    wait: Optional(.delay(
                        .init(
                            per: Optional(.agent),
                            after: TimeSpan(
                                value: 1,
                                unit: .minutes
                            )
                        )
                    )),
                    rateLimit: Optional(TriggerRateLimit(
                        max: Optional(1),
                        window: TimeSpan(
                            value: 1,
                            unit: .minutes
                        ),
                        per: Optional(.agent)
                    )),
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
                ),
                EventTriggerResponse(
                    triggerId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    enabled: true,
                    functionBinding: Optional(FunctionVersionBinding(
                        functionId: EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        versionId: EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        )
                    )),
                    nextFireAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    timingActive: Optional(true),
                    type: .conversationCreated,
                    condition: Optional(.userEventName(
                        .init(
                            operator: .in,
                            names: [
                                .buttonClicked,
                                .buttonClicked
                            ]
                        )
                    )),
                    schedule: Optional(TriggerSchedule(
                        spec: .interval(
                            .init(
                                every: .day,
                                at: Optional("at"),
                                timezone: Optional("timezone"),
                                day: Optional(.monday)
                            )
                        ),
                        endAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        maxFires: Optional(1)
                    )),
                    wait: Optional(.delay(
                        .init(
                            per: Optional(.agent),
                            after: TimeSpan(
                                value: 1,
                                unit: .minutes
                            )
                        )
                    )),
                    rateLimit: Optional(TriggerRateLimit(
                        max: Optional(1),
                        window: TimeSpan(
                            value: 1,
                            unit: .minutes
                        ),
                        per: Optional(.agent)
                    )),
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
            ],
            number: 1,
            size: 1,
            totalElements: 1000000,
            totalPages: 1
        )
        let response = try await client.triggers.search(
            request: EventTriggersSearchRequest(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createOrUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "triggerId": {
                    "referenceId": "store-in-snowflake",
                    "appId": "snowflake",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "EVENT_TRIGGER"
                  },
                  "name": "Store in Snowflake",
                  "description": "Stores conversation data in Snowflake",
                  "type": "CONVERSATION_CREATED",
                  "enabled": true,
                  "createdAt": "2026-01-15T10:30:00Z",
                  "updatedAt": "2026-01-15T10:30:00Z",
                  "status": "ACTIVE"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EventTriggerResponse(
            triggerId: EntityId(
                referenceId: "store-in-snowflake",
                appId: "snowflake",
                organizationId: "acme",
                agentId: "support",
                type: .eventTrigger
            ),
            name: "Store in Snowflake",
            description: Optional("Stores conversation data in Snowflake"),
            type: .conversationCreated,
            enabled: true,
            createdAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
            status: .active
        )
        let response = try await client.triggers.createOrUpdate(
            request: EventTriggerRequest(
                type: .conversationCreated,
                description: "Stores conversation data in Snowflake",
                triggerId: EntityIdBase(
                    referenceId: "store-in-snowflake"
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
                  "triggerId": {
                    "referenceId": "store-in-snowflake",
                    "appId": "snowflake",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "EVENT_TRIGGER"
                  },
                  "name": "Store in Snowflake",
                  "description": "Stores conversation data in Snowflake",
                  "type": "CONVERSATION_CREATED",
                  "enabled": true,
                  "createdAt": "2026-01-15T10:30:00Z",
                  "updatedAt": "2026-01-15T10:30:00Z",
                  "status": "ACTIVE"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EventTriggerResponse(
            triggerId: EntityId(
                referenceId: "store-in-snowflake",
                appId: "snowflake",
                organizationId: "acme",
                agentId: "support",
                type: .eventTrigger
            ),
            name: "Store in Snowflake",
            description: Optional("Stores conversation data in Snowflake"),
            type: .conversationCreated,
            enabled: true,
            createdAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-01-15T10:30:00Z", strategy: .iso8601),
            status: .active
        )
        let response = try await client.triggers.get(
            triggerReferenceId: "store-in-snowflake",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func partialUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "triggerId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "enabled": true,
                  "functionBinding": {
                    "functionId": {
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "versionId": {
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    }
                  },
                  "nextFireAt": "2024-01-15T09:30:00Z",
                  "timingActive": true,
                  "type": "CONVERSATION_CREATED",
                  "condition": {
                    "eventConditionType": "userEventName",
                    "operator": "IN",
                    "names": [
                      "BUTTON_CLICKED",
                      "BUTTON_CLICKED"
                    ]
                  },
                  "schedule": {
                    "spec": {
                      "scheduleType": "interval",
                      "every": "DAY",
                      "at": "at",
                      "timezone": "timezone",
                      "day": "MONDAY"
                    },
                    "endAt": "2024-01-15T09:30:00Z",
                    "maxFires": 1
                  },
                  "wait": {
                    "waitType": "delay",
                    "per": "AGENT",
                    "after": {
                      "value": 1,
                      "unit": "MINUTES"
                    }
                  },
                  "rateLimit": {
                    "max": 1,
                    "window": {
                      "value": 1,
                      "unit": "MINUTES"
                    },
                    "per": "AGENT"
                  },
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
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EventTriggerResponse(
            triggerId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            enabled: true,
            functionBinding: Optional(FunctionVersionBinding(
                functionId: EntityIdWithoutAgent(
                    type: .agent,
                    appId: "appId",
                    referenceId: "x"
                ),
                versionId: EntityIdWithoutAgent(
                    type: .agent,
                    appId: "appId",
                    referenceId: "x"
                )
            )),
            nextFireAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            timingActive: Optional(true),
            type: .conversationCreated,
            condition: Optional(.userEventName(
                .init(
                    operator: .in,
                    names: [
                        .buttonClicked,
                        .buttonClicked
                    ]
                )
            )),
            schedule: Optional(TriggerSchedule(
                spec: .interval(
                    .init(
                        every: .day,
                        at: Optional("at"),
                        timezone: Optional("timezone"),
                        day: Optional(.monday)
                    )
                ),
                endAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                maxFires: Optional(1)
            )),
            wait: Optional(.delay(
                .init(
                    per: Optional(.agent),
                    after: TimeSpan(
                        value: 1,
                        unit: .minutes
                    )
                )
            )),
            rateLimit: Optional(TriggerRateLimit(
                max: Optional(1),
                window: TimeSpan(
                    value: 1,
                    unit: .minutes
                ),
                per: Optional(.agent)
            )),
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
        let response = try await client.triggers.partialUpdate(
            triggerReferenceId: "triggerReferenceId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}