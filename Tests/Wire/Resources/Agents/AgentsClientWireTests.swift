import Foundation
import Testing
import Api

@Suite("AgentsClient Wire Tests") struct AgentsClientWireTests {
    @Test func search1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "agents": [
                    {
                      "agentId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "name": "name",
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
                      "environment": "DEMO",
                      "status": "ACTIVE",
                      "defaultTimezone": "defaultTimezone",
                      "enabledPiiCategories": [
                        "Name"
                      ],
                      "migrations": {
                        "charterMode": true,
                        "versionedEntityTypes": [
                          "AGENT"
                        ]
                      },
                      "systemFallbackMessage": "systemFallbackMessage",
                      "prompting": {
                        "persona": "CASUAL_BUDDY",
                        "additionalPromptText": "additionalPromptText",
                        "categoryGenerationPromptText": "categoryGenerationPromptText",
                        "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText",
                        "rejectQuestionsWithoutKnowledge": true
                      },
                      "categoryIntelligentFieldId": {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "voice": {
                        "style": "BRIGHT",
                        "speed": "SLOWER",
                        "recording": "ON",
                        "thinkingAudio": "OFF"
                      }
                    },
                    {
                      "agentId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "name": "name",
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
                      "environment": "DEMO",
                      "status": "ACTIVE",
                      "defaultTimezone": "defaultTimezone",
                      "enabledPiiCategories": [
                        "Name"
                      ],
                      "migrations": {
                        "charterMode": true,
                        "versionedEntityTypes": [
                          "AGENT"
                        ]
                      },
                      "systemFallbackMessage": "systemFallbackMessage",
                      "prompting": {
                        "persona": "CASUAL_BUDDY",
                        "additionalPromptText": "additionalPromptText",
                        "categoryGenerationPromptText": "categoryGenerationPromptText",
                        "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText",
                        "rejectQuestionsWithoutKnowledge": true
                      },
                      "categoryIntelligentFieldId": {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "voice": {
                        "style": "BRIGHT",
                        "speed": "SLOWER",
                        "recording": "ON",
                        "thinkingAudio": "OFF"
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
        let expectedResponse = AgentsSearchResponse(
            agents: [
                Agent(
                    agentId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    name: "name",
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
                    environment: .demo,
                    status: .active,
                    defaultTimezone: "defaultTimezone",
                    enabledPiiCategories: [],
                    migrations: AgentMigrations(
                        charterMode: true,
                        versionedEntityTypes: []
                    ),
                    systemFallbackMessage: Optional("systemFallbackMessage"),
                    prompting: AgentPrompting(
                        persona: .casualBuddy,
                        additionalPromptText: Optional("additionalPromptText"),
                        categoryGenerationPromptText: Optional("categoryGenerationPromptText"),
                        contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText"),
                        rejectQuestionsWithoutKnowledge: true
                    ),
                    categoryIntelligentFieldId: Optional(EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )),
                    voice: VoiceSettings(
                        style: .bright,
                        speed: .slower,
                        recording: .on,
                        thinkingAudio: Optional(.off)
                    )
                ),
                Agent(
                    agentId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    name: "name",
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
                    environment: .demo,
                    status: .active,
                    defaultTimezone: "defaultTimezone",
                    enabledPiiCategories: [],
                    migrations: AgentMigrations(
                        charterMode: true,
                        versionedEntityTypes: []
                    ),
                    systemFallbackMessage: Optional("systemFallbackMessage"),
                    prompting: AgentPrompting(
                        persona: .casualBuddy,
                        additionalPromptText: Optional("additionalPromptText"),
                        categoryGenerationPromptText: Optional("categoryGenerationPromptText"),
                        contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText"),
                        rejectQuestionsWithoutKnowledge: true
                    ),
                    categoryIntelligentFieldId: Optional(EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )),
                    voice: VoiceSettings(
                        style: .bright,
                        speed: .slower,
                        recording: .on,
                        thinkingAudio: Optional(.off)
                    )
                )
            ],
            number: 1,
            size: 1,
            totalElements: 1000000,
            totalPages: 1
        )
        let response = try await client.agents.search(
            request: AgentsSearchRequest(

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
                [
                  {
                    "agentId": {
                      "organizationId": "organizationId",
                      "agentId": "agentId",
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "name": "name",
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
                    "environment": "DEMO",
                    "status": "ACTIVE",
                    "defaultTimezone": "defaultTimezone",
                    "enabledPiiCategories": [
                      "Name"
                    ],
                    "migrations": {
                      "charterMode": true,
                      "versionedEntityTypes": [
                        "AGENT"
                      ]
                    },
                    "systemFallbackMessage": "systemFallbackMessage",
                    "prompting": {
                      "persona": "CASUAL_BUDDY",
                      "additionalPromptText": "additionalPromptText",
                      "categoryGenerationPromptText": "categoryGenerationPromptText",
                      "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText",
                      "rejectQuestionsWithoutKnowledge": true
                    },
                    "categoryIntelligentFieldId": {
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "voice": {
                      "style": "BRIGHT",
                      "speed": "SLOWER",
                      "recording": "ON",
                      "thinkingAudio": "OFF"
                    }
                  },
                  {
                    "agentId": {
                      "organizationId": "organizationId",
                      "agentId": "agentId",
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "name": "name",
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
                    "environment": "DEMO",
                    "status": "ACTIVE",
                    "defaultTimezone": "defaultTimezone",
                    "enabledPiiCategories": [
                      "Name"
                    ],
                    "migrations": {
                      "charterMode": true,
                      "versionedEntityTypes": [
                        "AGENT"
                      ]
                    },
                    "systemFallbackMessage": "systemFallbackMessage",
                    "prompting": {
                      "persona": "CASUAL_BUDDY",
                      "additionalPromptText": "additionalPromptText",
                      "categoryGenerationPromptText": "categoryGenerationPromptText",
                      "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText",
                      "rejectQuestionsWithoutKnowledge": true
                    },
                    "categoryIntelligentFieldId": {
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "voice": {
                      "style": "BRIGHT",
                      "speed": "SLOWER",
                      "recording": "ON",
                      "thinkingAudio": "OFF"
                    }
                  }
                ]
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            Agent(
                agentId: EntityId(
                    organizationId: "organizationId",
                    agentId: "agentId",
                    type: .agent,
                    appId: "appId",
                    referenceId: "x"
                ),
                name: "name",
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
                environment: .demo,
                status: .active,
                defaultTimezone: "defaultTimezone",
                enabledPiiCategories: [],
                migrations: AgentMigrations(
                    charterMode: true,
                    versionedEntityTypes: []
                ),
                systemFallbackMessage: Optional("systemFallbackMessage"),
                prompting: AgentPrompting(
                    persona: .casualBuddy,
                    additionalPromptText: Optional("additionalPromptText"),
                    categoryGenerationPromptText: Optional("categoryGenerationPromptText"),
                    contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText"),
                    rejectQuestionsWithoutKnowledge: true
                ),
                categoryIntelligentFieldId: Optional(EntityIdWithoutAgent(
                    type: .agent,
                    appId: "appId",
                    referenceId: "x"
                )),
                voice: VoiceSettings(
                    style: .bright,
                    speed: .slower,
                    recording: .on,
                    thinkingAudio: Optional(.off)
                )
            ),
            Agent(
                agentId: EntityId(
                    organizationId: "organizationId",
                    agentId: "agentId",
                    type: .agent,
                    appId: "appId",
                    referenceId: "x"
                ),
                name: "name",
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
                environment: .demo,
                status: .active,
                defaultTimezone: "defaultTimezone",
                enabledPiiCategories: [],
                migrations: AgentMigrations(
                    charterMode: true,
                    versionedEntityTypes: []
                ),
                systemFallbackMessage: Optional("systemFallbackMessage"),
                prompting: AgentPrompting(
                    persona: .casualBuddy,
                    additionalPromptText: Optional("additionalPromptText"),
                    categoryGenerationPromptText: Optional("categoryGenerationPromptText"),
                    contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText"),
                    rejectQuestionsWithoutKnowledge: true
                ),
                categoryIntelligentFieldId: Optional(EntityIdWithoutAgent(
                    type: .agent,
                    appId: "appId",
                    referenceId: "x"
                )),
                voice: VoiceSettings(
                    style: .bright,
                    speed: .slower,
                    recording: .on,
                    thinkingAudio: Optional(.off)
                )
            )
        ]
        let response = try await client.agents.list(
            organizationReferenceId: "organizationReferenceId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "agentId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "name": "name",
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
                  "environment": "DEMO",
                  "status": "ACTIVE",
                  "defaultTimezone": "defaultTimezone",
                  "enabledPiiCategories": [
                    "Name"
                  ],
                  "migrations": {
                    "charterMode": true,
                    "versionedEntityTypes": [
                      "AGENT"
                    ]
                  },
                  "systemFallbackMessage": "systemFallbackMessage",
                  "prompting": {
                    "persona": "CASUAL_BUDDY",
                    "additionalPromptText": "additionalPromptText",
                    "categoryGenerationPromptText": "categoryGenerationPromptText",
                    "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText",
                    "rejectQuestionsWithoutKnowledge": true
                  },
                  "categoryIntelligentFieldId": {
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "voice": {
                    "style": "BRIGHT",
                    "speed": "SLOWER",
                    "recording": "ON",
                    "thinkingAudio": "OFF"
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
        let expectedResponse = Agent(
            agentId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            name: "name",
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
            environment: .demo,
            status: .active,
            defaultTimezone: "defaultTimezone",
            enabledPiiCategories: [],
            migrations: AgentMigrations(
                charterMode: true,
                versionedEntityTypes: []
            ),
            systemFallbackMessage: Optional("systemFallbackMessage"),
            prompting: AgentPrompting(
                persona: .casualBuddy,
                additionalPromptText: Optional("additionalPromptText"),
                categoryGenerationPromptText: Optional("categoryGenerationPromptText"),
                contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText"),
                rejectQuestionsWithoutKnowledge: true
            ),
            categoryIntelligentFieldId: Optional(EntityIdWithoutAgent(
                type: .agent,
                appId: "appId",
                referenceId: "x"
            )),
            voice: VoiceSettings(
                style: .bright,
                speed: .slower,
                recording: .on,
                thinkingAudio: Optional(.off)
            )
        )
        let response = try await client.agents.create(
            organizationReferenceId: "organizationReferenceId",
            agentReferenceId: "agentReferenceId",
            request: CreateAgentRequest(
                name: "name",
                environment: .demo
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
                  "agentId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "name": "name",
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
                  "environment": "DEMO",
                  "status": "ACTIVE",
                  "defaultTimezone": "defaultTimezone",
                  "enabledPiiCategories": [
                    "Name"
                  ],
                  "migrations": {
                    "charterMode": true,
                    "versionedEntityTypes": [
                      "AGENT"
                    ]
                  },
                  "systemFallbackMessage": "systemFallbackMessage",
                  "prompting": {
                    "persona": "CASUAL_BUDDY",
                    "additionalPromptText": "additionalPromptText",
                    "categoryGenerationPromptText": "categoryGenerationPromptText",
                    "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText",
                    "rejectQuestionsWithoutKnowledge": true
                  },
                  "categoryIntelligentFieldId": {
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "voice": {
                    "style": "BRIGHT",
                    "speed": "SLOWER",
                    "recording": "ON",
                    "thinkingAudio": "OFF"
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
        let expectedResponse = Agent(
            agentId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            name: "name",
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
            environment: .demo,
            status: .active,
            defaultTimezone: "defaultTimezone",
            enabledPiiCategories: [],
            migrations: AgentMigrations(
                charterMode: true,
                versionedEntityTypes: []
            ),
            systemFallbackMessage: Optional("systemFallbackMessage"),
            prompting: AgentPrompting(
                persona: .casualBuddy,
                additionalPromptText: Optional("additionalPromptText"),
                categoryGenerationPromptText: Optional("categoryGenerationPromptText"),
                contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText"),
                rejectQuestionsWithoutKnowledge: true
            ),
            categoryIntelligentFieldId: Optional(EntityIdWithoutAgent(
                type: .agent,
                appId: "appId",
                referenceId: "x"
            )),
            voice: VoiceSettings(
                style: .bright,
                speed: .slower,
                recording: .on,
                thinkingAudio: Optional(.off)
            )
        )
        let response = try await client.agents.get(
            organizationReferenceId: "organizationReferenceId",
            agentReferenceId: "agentReferenceId",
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
                  "agentId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "name": "name",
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
                  "environment": "DEMO",
                  "status": "ACTIVE",
                  "defaultTimezone": "defaultTimezone",
                  "enabledPiiCategories": [
                    "Name"
                  ],
                  "migrations": {
                    "charterMode": true,
                    "versionedEntityTypes": [
                      "AGENT"
                    ]
                  },
                  "systemFallbackMessage": "systemFallbackMessage",
                  "prompting": {
                    "persona": "CASUAL_BUDDY",
                    "additionalPromptText": "additionalPromptText",
                    "categoryGenerationPromptText": "categoryGenerationPromptText",
                    "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText",
                    "rejectQuestionsWithoutKnowledge": true
                  },
                  "categoryIntelligentFieldId": {
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "voice": {
                    "style": "BRIGHT",
                    "speed": "SLOWER",
                    "recording": "ON",
                    "thinkingAudio": "OFF"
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
        let expectedResponse = Agent(
            agentId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            name: "name",
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
            environment: .demo,
            status: .active,
            defaultTimezone: "defaultTimezone",
            enabledPiiCategories: [],
            migrations: AgentMigrations(
                charterMode: true,
                versionedEntityTypes: []
            ),
            systemFallbackMessage: Optional("systemFallbackMessage"),
            prompting: AgentPrompting(
                persona: .casualBuddy,
                additionalPromptText: Optional("additionalPromptText"),
                categoryGenerationPromptText: Optional("categoryGenerationPromptText"),
                contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText"),
                rejectQuestionsWithoutKnowledge: true
            ),
            categoryIntelligentFieldId: Optional(EntityIdWithoutAgent(
                type: .agent,
                appId: "appId",
                referenceId: "x"
            )),
            voice: VoiceSettings(
                style: .bright,
                speed: .slower,
                recording: .on,
                thinkingAudio: Optional(.off)
            )
        )
        let response = try await client.agents.patch(
            organizationReferenceId: "organizationReferenceId",
            agentReferenceId: "agentReferenceId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getVersionedSettings1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "systemFallbackMessage": "systemFallbackMessage",
                  "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VersionedAgentSettings(
            systemFallbackMessage: Optional("systemFallbackMessage"),
            contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText")
        )
        let response = try await client.agents.getVersionedSettings(
            organizationReferenceId: "organizationReferenceId",
            agentReferenceId: "agentReferenceId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func patchVersionedSettings1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "systemFallbackMessage": "systemFallbackMessage",
                  "contentSafetyViolationResponsePromptText": "contentSafetyViolationResponsePromptText"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VersionedAgentSettings(
            systemFallbackMessage: Optional("systemFallbackMessage"),
            contentSafetyViolationResponsePromptText: Optional("contentSafetyViolationResponsePromptText")
        )
        let response = try await client.agents.patchVersionedSettings(
            organizationReferenceId: "organizationReferenceId",
            agentReferenceId: "agentReferenceId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}