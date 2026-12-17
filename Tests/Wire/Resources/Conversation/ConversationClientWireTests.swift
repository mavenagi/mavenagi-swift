import Foundation
import Testing
import Api

@Suite("ConversationClient Wire Tests") struct ConversationClientWireTests {
    @Test func initialize1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "conversationId": {
                    "referenceId": "conversation-0",
                    "appId": "myapp",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "CONVERSATION"
                  },
                  "audience": {
                    "type": "allUsers"
                  },
                  "deleted": false,
                  "open": true,
                  "llmEnabled": true,
                  "conversationMode": "TEXT",
                  "analysis": {},
                  "summary": {
                    "actionIds": [],
                    "incompleteActionIds": [],
                    "matchedCharterIds": [],
                    "matchedCharterNames": [],
                    "matchedSegmentedCharterNames": [],
                    "insertCount": 0,
                    "thumbsUpCount": 0,
                    "thumbsDownCount": 0,
                    "handoffCount": 0,
                    "userMessageCount": 0,
                    "botMessageCount": 0,
                    "humanAgents": [],
                    "humanAgentsWithInserts": [],
                    "users": [],
                    "userIdentifiers": [],
                    "involvedAppIds": [
                      "myapp"
                    ]
                  },
                  "metadata": {},
                  "allMetadata": {},
                  "attachments": [],
                  "messages": [],
                  "executionMode": "LIVE",
                  "conversationKickoffResults": []
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InitializeConversationResponse(
            conversationId: EntityId(
                referenceId: "conversation-0",
                appId: "myapp",
                organizationId: "acme",
                agentId: "support",
                type: .conversation
            ),
            audience: .allUsers(
                .init(

                )
            ),
            deleted: false,
            open: true,
            llmEnabled: true,
            conversationMode: Optional(.text),
            analysis: ConversationAnalysis(

            ),
            summary: ConversationSummary(
                actionIds: [],
                incompleteActionIds: [],
                matchedCharterIds: [],
                matchedCharterNames: [],
                matchedSegmentedCharterNames: [],
                insertCount: 0,
                thumbsUpCount: 0,
                thumbsDownCount: 0,
                handoffCount: 0,
                userMessageCount: 0,
                botMessageCount: 0,
                humanAgents: [],
                humanAgentsWithInserts: [],
                users: [],
                userIdentifiers: [],
                involvedAppIds: []
            ),
            metadata: Optional([:]),
            allMetadata: [:],
            attachments: [],
            messages: [],
            executionMode: .live,
            conversationKickoffResults: []
        )
        let response = try await client.conversation.initialize(
            request: ConversationRequest(
                conversationId: EntityIdBase(
                    referenceId: "conversation-0"
                ),
                messages: []
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func initialize2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "conversationId": {
                    "referenceId": "conversation-0",
                    "appId": "myapp",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "CONVERSATION"
                  },
                  "audience": {
                    "type": "allUsers"
                  },
                  "deleted": false,
                  "open": true,
                  "llmEnabled": true,
                  "conversationMode": "TEXT",
                  "analysis": {},
                  "summary": {
                    "actionIds": [],
                    "incompleteActionIds": [],
                    "matchedCharterIds": [],
                    "matchedCharterNames": [],
                    "matchedSegmentedCharterNames": [],
                    "insertCount": 0,
                    "thumbsUpCount": 0,
                    "thumbsDownCount": 0,
                    "handoffCount": 0,
                    "userMessageCount": 0,
                    "botMessageCount": 0,
                    "humanAgents": [],
                    "humanAgentsWithInserts": [],
                    "users": [],
                    "userIdentifiers": [],
                    "involvedAppIds": [
                      "myapp"
                    ]
                  },
                  "metadata": {},
                  "allMetadata": {},
                  "attachments": [],
                  "messages": [],
                  "executionMode": "LIVE",
                  "conversationKickoffResults": []
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InitializeConversationResponse(
            conversationId: EntityId(
                referenceId: "conversation-0",
                appId: "myapp",
                organizationId: "acme",
                agentId: "support",
                type: .conversation
            ),
            audience: .allUsers(
                .init(

                )
            ),
            deleted: false,
            open: true,
            llmEnabled: true,
            conversationMode: Optional(.text),
            analysis: ConversationAnalysis(

            ),
            summary: ConversationSummary(
                actionIds: [],
                incompleteActionIds: [],
                matchedCharterIds: [],
                matchedCharterNames: [],
                matchedSegmentedCharterNames: [],
                insertCount: 0,
                thumbsUpCount: 0,
                thumbsDownCount: 0,
                handoffCount: 0,
                userMessageCount: 0,
                botMessageCount: 0,
                humanAgents: [],
                humanAgentsWithInserts: [],
                users: [],
                userIdentifiers: [],
                involvedAppIds: []
            ),
            metadata: Optional([:]),
            allMetadata: [:],
            attachments: [],
            messages: [],
            executionMode: .live,
            conversationKickoffResults: []
        )
        let response = try await client.conversation.initialize(
            request: ConversationRequest(
                conversationId: EntityIdBase(
                    referenceId: "simulation-0"
                ),
                simulationContext: SimulationContext(
                    actionMocks: [
                        SimulationActionMock(
                            actionId: EntityIdWithoutAgent(
                                type: .action,
                                appId: "my-app",
                                referenceId: "refund-order"
                            ),
                            behavior: SimulationActionBehavior.fixedResponse(
                                .init(
                                    response: "Refunded order {{orderId}}"
                                )
                            )
                        ),
                        SimulationActionMock(
                            actionId: EntityIdWithoutAgent(
                                type: .action,
                                appId: "my-app",
                                referenceId: "get-order-status"
                            ),
                            behavior: SimulationActionBehavior.fixedResponse(
                                .init(
                                    response: "Order {{orderId}} was not found",
                                    status: .error,
                                    errorMessage: "No order with ID {{orderId}}"
                                )
                            )
                        )
                    ],
                    defaultActionBehavior: SimulationActionBehavior.callApp(
                        .init(

                        )
                    )
                ),
                messages: []
            ),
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
                  "conversationId": {
                    "referenceId": "conversation-0",
                    "appId": "myapp",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "CONVERSATION"
                  },
                  "audience": {
                    "type": "allUsers"
                  },
                  "deleted": false,
                  "open": false,
                  "llmEnabled": true,
                  "executionMode": "LIVE",
                  "conversationMode": "TEXT",
                  "analysis": {
                    "resolutionStatus": "RESOLVED",
                    "sentiment": "POSITIVE",
                    "resolvedByMaven": true
                  },
                  "summary": {
                    "actionIds": [],
                    "incompleteActionIds": [],
                    "matchedCharterIds": [],
                    "matchedCharterNames": [],
                    "matchedSegmentedCharterNames": [],
                    "insertCount": 0,
                    "thumbsUpCount": 0,
                    "thumbsDownCount": 0,
                    "handoffCount": 0,
                    "userMessageCount": 1,
                    "botMessageCount": 1,
                    "humanAgents": [],
                    "humanAgentsWithInserts": [],
                    "users": [],
                    "userIdentifiers": [],
                    "involvedAppIds": [
                      "myapp"
                    ]
                  },
                  "metadata": {},
                  "allMetadata": {},
                  "attachments": [],
                  "messages": [
                    {
                      "type": "user",
                      "userMessageType": "USER",
                      "conversationMessageId": {
                        "referenceId": "message-0",
                        "appId": "myapp",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "CONVERSATION_MESSAGE"
                      },
                      "status": "UNKNOWN",
                      "userId": {
                        "referenceId": "user-0"
                      },
                      "text": "How do I reset my password?",
                      "attachments": [
                        {
                          "url": "https://example.com/attachment-0",
                          "type": "image/png",
                          "status": "ACCEPTED",
                          "sizeBytes": 1234
                        }
                      ]
                    },
                    {
                      "type": "bot",
                      "botMessageType": "BOT_RESPONSE",
                      "conversationMessageId": {
                        "referenceId": "message-1",
                        "appId": "myapp",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "CONVERSATION_MESSAGE"
                      },
                      "status": "SENT",
                      "responses": [
                        {
                          "type": "text",
                          "text": "Hi! Go to acme.com/reset-password"
                        }
                      ],
                      "metadata": {
                        "followupQuestions": [
                          "What if I did not get the reset email?"
                        ],
                        "sources": []
                      }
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
        let expectedResponse = ConversationResponse(
            conversationId: EntityId(
                referenceId: "conversation-0",
                appId: "myapp",
                organizationId: "acme",
                agentId: "support",
                type: .conversation
            ),
            audience: .allUsers(
                .init(

                )
            ),
            deleted: false,
            open: false,
            llmEnabled: true,
            executionMode: .live,
            conversationMode: Optional(.text),
            analysis: ConversationAnalysis(
                resolutionStatus: Optional(.resolved),
                sentiment: Optional(.positive),
                resolvedByMaven: Optional(true)
            ),
            summary: ConversationSummary(
                actionIds: [],
                incompleteActionIds: [],
                matchedCharterIds: [],
                matchedCharterNames: [],
                matchedSegmentedCharterNames: [],
                insertCount: 0,
                thumbsUpCount: 0,
                thumbsDownCount: 0,
                handoffCount: 0,
                userMessageCount: 1,
                botMessageCount: 1,
                humanAgents: [],
                humanAgentsWithInserts: [],
                users: [],
                userIdentifiers: [],
                involvedAppIds: []
            ),
            metadata: Optional([:]),
            allMetadata: [:],
            attachments: [],
            messages: [
                .user(
                    .init(
                        userMessageType: .user,
                        conversationMessageId: EntityId(
                            referenceId: "message-0",
                            appId: "myapp",
                            organizationId: "acme",
                            agentId: "support",
                            type: .conversationMessage
                        ),
                        status: .unknown,
                        userId: EntityIdBase(
                            referenceId: "user-0"
                        ),
                        text: "How do I reset my password?",
                        attachments: [
                            AttachmentResponse(
                                url: Optional("https://example.com/attachment-0"),
                                type: "image/png",
                                status: .accepted,
                                sizeBytes: Optional(1234)
                            )
                        ]
                    )
                ),
                .bot(
                    .init(
                        botMessageType: .botResponse,
                        conversationMessageId: EntityId(
                            referenceId: "message-1",
                            appId: "myapp",
                            organizationId: "acme",
                            agentId: "support",
                            type: .conversationMessage
                        ),
                        status: .sent,
                        responses: [
                            .text(
                                .init(
                                    text: "Hi! Go to acme.com/reset-password"
                                )
                            )
                        ],
                        metadata: BotResponseMetadata(
                            followupQuestions: [
                                "What if I did not get the reset email?"
                            ],
                            sources: []
                        )
                    )
                )
            ]
        )
        let response = try await client.conversation.patch(
            conversationId: "conversation-0",
            request: ConversationPatchRequest(
                llmEnabled: true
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
                  "messages": [
                    {
                      "type": "user",
                      "conversationMessageId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "language": "language",
                      "attachments": [
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        },
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        }
                      ],
                      "agentUserId": "agentUserId",
                      "userDisplayName": "userDisplayName",
                      "status": "SENDING",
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
                      "responseState": "NOT_ASKED",
                      "timezone": "timezone",
                      "logic": {
                        "piiRedactions": [
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          },
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          }
                        ]
                      },
                      "userId": {
                        "referenceId": "x"
                      },
                      "text": "text",
                      "userMessageType": "USER",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "appMetadata": {
                        "appMetadata": "appMetadata"
                      }
                    },
                    {
                      "type": "user",
                      "conversationMessageId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "language": "language",
                      "attachments": [
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        },
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        }
                      ],
                      "agentUserId": "agentUserId",
                      "userDisplayName": "userDisplayName",
                      "status": "SENDING",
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
                      "responseState": "NOT_ASKED",
                      "timezone": "timezone",
                      "logic": {
                        "piiRedactions": [
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          },
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          }
                        ]
                      },
                      "userId": {
                        "referenceId": "x"
                      },
                      "text": "text",
                      "userMessageType": "USER",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "appMetadata": {
                        "appMetadata": "appMetadata"
                      }
                    }
                  ],
                  "attachments": [
                    {
                      "url": "url",
                      "sizeBytes": 1000000,
                      "status": "PENDING",
                      "type": "type",
                      "name": "name"
                    },
                    {
                      "url": "url",
                      "sizeBytes": 1000000,
                      "status": "PENDING",
                      "type": "type",
                      "name": "name"
                    }
                  ],
                  "audience": {
                    "type": "allUsers"
                  },
                  "responseConfig": {
                    "capabilities": [
                      "MARKDOWN",
                      "MARKDOWN"
                    ],
                    "isCopilot": true,
                    "responseLength": "SHORT",
                    "contextFilter": {
                      "scopeType": "byEntities",
                      "entities": [
                        {
                          "entityId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "scopeEntityId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        }
                      ]
                    }
                  },
                  "subject": "subject",
                  "url": "url",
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
                  "tags": [
                    "tags"
                  ],
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "allMetadata": {
                    "allMetadata": {
                      "allMetadata": "allMetadata"
                    }
                  },
                  "conversationId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "analysis": {
                    "userRequest": "userRequest",
                    "agentResponse": "agentResponse",
                    "resolutionStatus": "UNKNOWN",
                    "category": "category",
                    "sentiment": "POSITIVE",
                    "quality": "GOOD",
                    "qualityReason": "MISSING_KNOWLEDGE",
                    "resolvedByMaven": true,
                    "primaryLanguage": "primaryLanguage",
                    "predictedNps": 1.1,
                    "csat": 1.1,
                    "intelligentFieldValues": [
                      {
                        "fieldId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "name": "name",
                        "entityId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "value": {
                          "key": "value"
                        },
                        "confidence": 1.1,
                        "rationale": "rationale",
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
                        "fieldId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "name": "name",
                        "entityId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "value": {
                          "key": "value"
                        },
                        "confidence": 1.1,
                        "rationale": "rationale",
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
                    ]
                  },
                  "summary": {
                    "actionIds": [
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "incompleteActionIds": [
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "matchedCharterIds": [
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "matchedCharterNames": [
                      "matchedCharterNames",
                      "matchedCharterNames"
                    ],
                    "matchedSegmentedCharterNames": [
                      "matchedSegmentedCharterNames",
                      "matchedSegmentedCharterNames"
                    ],
                    "insertCount": 1,
                    "thumbsUpCount": 1,
                    "thumbsDownCount": 1,
                    "handoffCount": 1,
                    "userMessageCount": 1,
                    "botMessageCount": 1,
                    "csat": 1.1,
                    "handleTime": 1000000,
                    "humanAgentResponseDelay": 1000000,
                    "humanAgents": [
                      "humanAgents",
                      "humanAgents"
                    ],
                    "humanAgentsWithInserts": [
                      "humanAgentsWithInserts",
                      "humanAgentsWithInserts"
                    ],
                    "users": [
                      "users",
                      "users"
                    ],
                    "userIdentifiers": [
                      "userIdentifiers",
                      "userIdentifiers"
                    ],
                    "lastUserMessage": "lastUserMessage",
                    "lastBotMessage": "lastBotMessage",
                    "involvedAppIds": [
                      "involvedAppIds"
                    ]
                  },
                  "deleted": true,
                  "open": true,
                  "llmEnabled": true,
                  "simulationContext": {
                    "additionalPromptText": "additionalPromptText",
                    "persona": "CASUAL_BUDDY",
                    "availableKnowledgeBases": [
                      {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "variantId": {
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "evaluateWithCharters": true,
                    "actionMocks": [
                      {
                        "actionId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "behavior": {
                          "type": "fixedResponse",
                          "effects": {
                            "conversationMetadata": {},
                            "userData": {}
                          },
                          "response": "response",
                          "data": {
                            "data": {
                              "key": "value"
                            }
                          },
                          "status": "SUCCESS",
                          "errorMessage": "errorMessage"
                        }
                      },
                      {
                        "actionId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "behavior": {
                          "type": "fixedResponse",
                          "effects": {
                            "conversationMetadata": {},
                            "userData": {}
                          },
                          "response": "response",
                          "data": {
                            "data": {
                              "key": "value"
                            }
                          },
                          "status": "SUCCESS",
                          "errorMessage": "errorMessage"
                        }
                      }
                    ],
                    "defaultActionBehavior": {
                      "type": "fixedResponse",
                      "effects": {
                        "conversationMetadata": {
                          "conversationMetadata": "conversationMetadata"
                        },
                        "userData": {
                          "data": {}
                        }
                      },
                      "response": "response",
                      "data": {
                        "data": {
                          "key": "value"
                        }
                      },
                      "status": "SUCCESS",
                      "errorMessage": "errorMessage"
                    }
                  },
                  "executionMode": "LIVE",
                  "relatedEntities": {
                    "SPAWN_FROM": [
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
                    ]
                  },
                  "conversationMode": "VOICE",
                  "variantId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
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
        let expectedResponse = ConversationResponse(
            messages: [
                .user(
                    .init(
                        conversationMessageId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        language: Optional("language"),
                        attachments: [
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            ),
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            )
                        ],
                        agentUserId: Optional("agentUserId"),
                        userDisplayName: Optional("userDisplayName"),
                        status: .sending,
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
                        responseState: Optional(.notAsked),
                        timezone: Optional("timezone"),
                        logic: Optional(UserMessageLogic(
                            piiRedactions: Optional([
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                ),
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                )
                            ])
                        )),
                        userId: EntityIdBase(
                            referenceId: "x"
                        ),
                        text: "text",
                        userMessageType: .user,
                        createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        appMetadata: Optional([
                            "appMetadata": "appMetadata"
                        ])
                    )
                ),
                .user(
                    .init(
                        conversationMessageId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        language: Optional("language"),
                        attachments: [
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            ),
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            )
                        ],
                        agentUserId: Optional("agentUserId"),
                        userDisplayName: Optional("userDisplayName"),
                        status: .sending,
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
                        responseState: Optional(.notAsked),
                        timezone: Optional("timezone"),
                        logic: Optional(UserMessageLogic(
                            piiRedactions: Optional([
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                ),
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                )
                            ])
                        )),
                        userId: EntityIdBase(
                            referenceId: "x"
                        ),
                        text: "text",
                        userMessageType: .user,
                        createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        appMetadata: Optional([
                            "appMetadata": "appMetadata"
                        ])
                    )
                )
            ],
            attachments: [
                AttachmentResponse(
                    url: Optional("url"),
                    sizeBytes: Optional(1000000),
                    status: .pending,
                    type: "type",
                    name: Optional("name")
                ),
                AttachmentResponse(
                    url: Optional("url"),
                    sizeBytes: Optional(1000000),
                    status: .pending,
                    type: "type",
                    name: Optional("name")
                )
            ],
            audience: .allUsers(
                .init(

                )
            ),
            responseConfig: Optional(ResponseConfig(
                capabilities: [
                    .markdown,
                    .markdown
                ],
                isCopilot: true,
                responseLength: .short,
                contextFilter: Optional(.byEntities(
                    .init(
                        entities: []
                    )
                ))
            )),
            subject: Optional("subject"),
            url: Optional("url"),
            createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
            tags: Optional([]),
            metadata: Optional([
                "metadata": "metadata"
            ]),
            allMetadata: [
                "allMetadata": [
                    "allMetadata": "allMetadata"
                ]
            ],
            conversationId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            analysis: ConversationAnalysis(
                userRequest: Optional("userRequest"),
                agentResponse: Optional("agentResponse"),
                resolutionStatus: Optional(.unknown),
                category: Optional("category"),
                sentiment: Optional(.positive),
                quality: Optional(.good),
                qualityReason: Optional(.missingKnowledge),
                resolvedByMaven: Optional(true),
                primaryLanguage: Optional("primaryLanguage"),
                predictedNps: Optional(1.1),
                csat: Optional(1.1),
                intelligentFieldValues: Optional([
                    IntelligentFieldValueResponse(
                        fieldId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        name: "name",
                        entityId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        value: Optional(JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )),
                        confidence: Optional(1.1),
                        rationale: Optional("rationale"),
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
                        ))
                    ),
                    IntelligentFieldValueResponse(
                        fieldId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        name: "name",
                        entityId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        value: Optional(JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )),
                        confidence: Optional(1.1),
                        rationale: Optional("rationale"),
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
                        ))
                    )
                ])
            ),
            summary: ConversationSummary(
                actionIds: [
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                ],
                incompleteActionIds: [
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                ],
                matchedCharterIds: [
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                ],
                matchedCharterNames: [
                    "matchedCharterNames",
                    "matchedCharterNames"
                ],
                matchedSegmentedCharterNames: [
                    "matchedSegmentedCharterNames",
                    "matchedSegmentedCharterNames"
                ],
                insertCount: 1,
                thumbsUpCount: 1,
                thumbsDownCount: 1,
                handoffCount: 1,
                userMessageCount: 1,
                botMessageCount: 1,
                csat: Optional(1.1),
                handleTime: Optional(1000000),
                humanAgentResponseDelay: Optional(1000000),
                humanAgents: [
                    "humanAgents",
                    "humanAgents"
                ],
                humanAgentsWithInserts: [
                    "humanAgentsWithInserts",
                    "humanAgentsWithInserts"
                ],
                users: [
                    "users",
                    "users"
                ],
                userIdentifiers: [
                    "userIdentifiers",
                    "userIdentifiers"
                ],
                lastUserMessage: Optional("lastUserMessage"),
                lastBotMessage: Optional("lastBotMessage"),
                involvedAppIds: []
            ),
            deleted: true,
            open: true,
            llmEnabled: true,
            simulationContext: Optional(SimulationContext(
                additionalPromptText: Optional("additionalPromptText"),
                persona: Optional(.casualBuddy),
                availableKnowledgeBases: Optional([]),
                variantId: Optional(EntityIdWithoutAgent(
                    type: .agent,
                    appId: "appId",
                    referenceId: "x"
                )),
                evaluateWithCharters: Optional(true),
                actionMocks: Optional([
                    SimulationActionMock(
                        actionId: EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        behavior: .fixedResponse(
                            .init(
                                effects: Optional(ActionEffects(
                                    conversationMetadata: Optional([:]),
                                    userData: Optional(UserDataEffect(

                                    ))
                                )),
                                response: "response",
                                data: Optional([
                                    "data": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ]),
                                status: Optional(.success),
                                errorMessage: Optional("errorMessage")
                            )
                        )
                    ),
                    SimulationActionMock(
                        actionId: EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        behavior: .fixedResponse(
                            .init(
                                effects: Optional(ActionEffects(
                                    conversationMetadata: Optional([:]),
                                    userData: Optional(UserDataEffect(

                                    ))
                                )),
                                response: "response",
                                data: Optional([
                                    "data": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ]),
                                status: Optional(.success),
                                errorMessage: Optional("errorMessage")
                            )
                        )
                    )
                ]),
                defaultActionBehavior: Optional(.fixedResponse(
                    .init(
                        effects: Optional(ActionEffects(
                            conversationMetadata: Optional([
                                "conversationMetadata": "conversationMetadata"
                            ]),
                            userData: Optional(UserDataEffect(
                                data: Optional([:])
                            ))
                        )),
                        response: "response",
                        data: Optional([
                            "data": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        status: Optional(.success),
                        errorMessage: Optional("errorMessage")
                    )
                ))
            )),
            executionMode: .live,
            relatedEntities: Optional([
                .spawnFrom: [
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
                ]
            ]),
            conversationMode: Optional(.voice),
            variantId: Optional(EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ))
        )
        let response = try await client.conversation.get(
            conversationId: "conversationId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func appendNewMessages1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "messages": [
                    {
                      "type": "user",
                      "conversationMessageId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "language": "language",
                      "attachments": [
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        },
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        }
                      ],
                      "agentUserId": "agentUserId",
                      "userDisplayName": "userDisplayName",
                      "status": "SENDING",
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
                      "responseState": "NOT_ASKED",
                      "timezone": "timezone",
                      "logic": {
                        "piiRedactions": [
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          },
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          }
                        ]
                      },
                      "userId": {
                        "referenceId": "x"
                      },
                      "text": "text",
                      "userMessageType": "USER",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "appMetadata": {
                        "appMetadata": "appMetadata"
                      }
                    },
                    {
                      "type": "user",
                      "conversationMessageId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "language": "language",
                      "attachments": [
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        },
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        }
                      ],
                      "agentUserId": "agentUserId",
                      "userDisplayName": "userDisplayName",
                      "status": "SENDING",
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
                      "responseState": "NOT_ASKED",
                      "timezone": "timezone",
                      "logic": {
                        "piiRedactions": [
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          },
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          }
                        ]
                      },
                      "userId": {
                        "referenceId": "x"
                      },
                      "text": "text",
                      "userMessageType": "USER",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "appMetadata": {
                        "appMetadata": "appMetadata"
                      }
                    }
                  ],
                  "attachments": [
                    {
                      "url": "url",
                      "sizeBytes": 1000000,
                      "status": "PENDING",
                      "type": "type",
                      "name": "name"
                    },
                    {
                      "url": "url",
                      "sizeBytes": 1000000,
                      "status": "PENDING",
                      "type": "type",
                      "name": "name"
                    }
                  ],
                  "audience": {
                    "type": "allUsers"
                  },
                  "responseConfig": {
                    "capabilities": [
                      "MARKDOWN",
                      "MARKDOWN"
                    ],
                    "isCopilot": true,
                    "responseLength": "SHORT",
                    "contextFilter": {
                      "scopeType": "byEntities",
                      "entities": [
                        {
                          "entityId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "scopeEntityId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        }
                      ]
                    }
                  },
                  "subject": "subject",
                  "url": "url",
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
                  "tags": [
                    "tags"
                  ],
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "allMetadata": {
                    "allMetadata": {
                      "allMetadata": "allMetadata"
                    }
                  },
                  "conversationId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "analysis": {
                    "userRequest": "userRequest",
                    "agentResponse": "agentResponse",
                    "resolutionStatus": "UNKNOWN",
                    "category": "category",
                    "sentiment": "POSITIVE",
                    "quality": "GOOD",
                    "qualityReason": "MISSING_KNOWLEDGE",
                    "resolvedByMaven": true,
                    "primaryLanguage": "primaryLanguage",
                    "predictedNps": 1.1,
                    "csat": 1.1,
                    "intelligentFieldValues": [
                      {
                        "fieldId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "name": "name",
                        "entityId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "value": {
                          "key": "value"
                        },
                        "confidence": 1.1,
                        "rationale": "rationale",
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
                        "fieldId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "name": "name",
                        "entityId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "value": {
                          "key": "value"
                        },
                        "confidence": 1.1,
                        "rationale": "rationale",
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
                    ]
                  },
                  "summary": {
                    "actionIds": [
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "incompleteActionIds": [
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "matchedCharterIds": [
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "matchedCharterNames": [
                      "matchedCharterNames",
                      "matchedCharterNames"
                    ],
                    "matchedSegmentedCharterNames": [
                      "matchedSegmentedCharterNames",
                      "matchedSegmentedCharterNames"
                    ],
                    "insertCount": 1,
                    "thumbsUpCount": 1,
                    "thumbsDownCount": 1,
                    "handoffCount": 1,
                    "userMessageCount": 1,
                    "botMessageCount": 1,
                    "csat": 1.1,
                    "handleTime": 1000000,
                    "humanAgentResponseDelay": 1000000,
                    "humanAgents": [
                      "humanAgents",
                      "humanAgents"
                    ],
                    "humanAgentsWithInserts": [
                      "humanAgentsWithInserts",
                      "humanAgentsWithInserts"
                    ],
                    "users": [
                      "users",
                      "users"
                    ],
                    "userIdentifiers": [
                      "userIdentifiers",
                      "userIdentifiers"
                    ],
                    "lastUserMessage": "lastUserMessage",
                    "lastBotMessage": "lastBotMessage",
                    "involvedAppIds": [
                      "involvedAppIds"
                    ]
                  },
                  "deleted": true,
                  "open": true,
                  "llmEnabled": true,
                  "simulationContext": {
                    "additionalPromptText": "additionalPromptText",
                    "persona": "CASUAL_BUDDY",
                    "availableKnowledgeBases": [
                      {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "variantId": {
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "evaluateWithCharters": true,
                    "actionMocks": [
                      {
                        "actionId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "behavior": {
                          "type": "fixedResponse",
                          "effects": {
                            "conversationMetadata": {},
                            "userData": {}
                          },
                          "response": "response",
                          "data": {
                            "data": {
                              "key": "value"
                            }
                          },
                          "status": "SUCCESS",
                          "errorMessage": "errorMessage"
                        }
                      },
                      {
                        "actionId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "behavior": {
                          "type": "fixedResponse",
                          "effects": {
                            "conversationMetadata": {},
                            "userData": {}
                          },
                          "response": "response",
                          "data": {
                            "data": {
                              "key": "value"
                            }
                          },
                          "status": "SUCCESS",
                          "errorMessage": "errorMessage"
                        }
                      }
                    ],
                    "defaultActionBehavior": {
                      "type": "fixedResponse",
                      "effects": {
                        "conversationMetadata": {
                          "conversationMetadata": "conversationMetadata"
                        },
                        "userData": {
                          "data": {}
                        }
                      },
                      "response": "response",
                      "data": {
                        "data": {
                          "key": "value"
                        }
                      },
                      "status": "SUCCESS",
                      "errorMessage": "errorMessage"
                    }
                  },
                  "executionMode": "LIVE",
                  "relatedEntities": {
                    "SPAWN_FROM": [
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
                    ]
                  },
                  "conversationMode": "VOICE",
                  "variantId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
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
        let expectedResponse = ConversationResponse(
            messages: [
                .user(
                    .init(
                        conversationMessageId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        language: Optional("language"),
                        attachments: [
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            ),
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            )
                        ],
                        agentUserId: Optional("agentUserId"),
                        userDisplayName: Optional("userDisplayName"),
                        status: .sending,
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
                        responseState: Optional(.notAsked),
                        timezone: Optional("timezone"),
                        logic: Optional(UserMessageLogic(
                            piiRedactions: Optional([
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                ),
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                )
                            ])
                        )),
                        userId: EntityIdBase(
                            referenceId: "x"
                        ),
                        text: "text",
                        userMessageType: .user,
                        createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        appMetadata: Optional([
                            "appMetadata": "appMetadata"
                        ])
                    )
                ),
                .user(
                    .init(
                        conversationMessageId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        language: Optional("language"),
                        attachments: [
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            ),
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            )
                        ],
                        agentUserId: Optional("agentUserId"),
                        userDisplayName: Optional("userDisplayName"),
                        status: .sending,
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
                        responseState: Optional(.notAsked),
                        timezone: Optional("timezone"),
                        logic: Optional(UserMessageLogic(
                            piiRedactions: Optional([
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                ),
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                )
                            ])
                        )),
                        userId: EntityIdBase(
                            referenceId: "x"
                        ),
                        text: "text",
                        userMessageType: .user,
                        createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        appMetadata: Optional([
                            "appMetadata": "appMetadata"
                        ])
                    )
                )
            ],
            attachments: [
                AttachmentResponse(
                    url: Optional("url"),
                    sizeBytes: Optional(1000000),
                    status: .pending,
                    type: "type",
                    name: Optional("name")
                ),
                AttachmentResponse(
                    url: Optional("url"),
                    sizeBytes: Optional(1000000),
                    status: .pending,
                    type: "type",
                    name: Optional("name")
                )
            ],
            audience: .allUsers(
                .init(

                )
            ),
            responseConfig: Optional(ResponseConfig(
                capabilities: [
                    .markdown,
                    .markdown
                ],
                isCopilot: true,
                responseLength: .short,
                contextFilter: Optional(.byEntities(
                    .init(
                        entities: []
                    )
                ))
            )),
            subject: Optional("subject"),
            url: Optional("url"),
            createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
            tags: Optional([]),
            metadata: Optional([
                "metadata": "metadata"
            ]),
            allMetadata: [
                "allMetadata": [
                    "allMetadata": "allMetadata"
                ]
            ],
            conversationId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            analysis: ConversationAnalysis(
                userRequest: Optional("userRequest"),
                agentResponse: Optional("agentResponse"),
                resolutionStatus: Optional(.unknown),
                category: Optional("category"),
                sentiment: Optional(.positive),
                quality: Optional(.good),
                qualityReason: Optional(.missingKnowledge),
                resolvedByMaven: Optional(true),
                primaryLanguage: Optional("primaryLanguage"),
                predictedNps: Optional(1.1),
                csat: Optional(1.1),
                intelligentFieldValues: Optional([
                    IntelligentFieldValueResponse(
                        fieldId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        name: "name",
                        entityId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        value: Optional(JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )),
                        confidence: Optional(1.1),
                        rationale: Optional("rationale"),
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
                        ))
                    ),
                    IntelligentFieldValueResponse(
                        fieldId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        name: "name",
                        entityId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        value: Optional(JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )),
                        confidence: Optional(1.1),
                        rationale: Optional("rationale"),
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
                        ))
                    )
                ])
            ),
            summary: ConversationSummary(
                actionIds: [
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                ],
                incompleteActionIds: [
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                ],
                matchedCharterIds: [
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                ],
                matchedCharterNames: [
                    "matchedCharterNames",
                    "matchedCharterNames"
                ],
                matchedSegmentedCharterNames: [
                    "matchedSegmentedCharterNames",
                    "matchedSegmentedCharterNames"
                ],
                insertCount: 1,
                thumbsUpCount: 1,
                thumbsDownCount: 1,
                handoffCount: 1,
                userMessageCount: 1,
                botMessageCount: 1,
                csat: Optional(1.1),
                handleTime: Optional(1000000),
                humanAgentResponseDelay: Optional(1000000),
                humanAgents: [
                    "humanAgents",
                    "humanAgents"
                ],
                humanAgentsWithInserts: [
                    "humanAgentsWithInserts",
                    "humanAgentsWithInserts"
                ],
                users: [
                    "users",
                    "users"
                ],
                userIdentifiers: [
                    "userIdentifiers",
                    "userIdentifiers"
                ],
                lastUserMessage: Optional("lastUserMessage"),
                lastBotMessage: Optional("lastBotMessage"),
                involvedAppIds: []
            ),
            deleted: true,
            open: true,
            llmEnabled: true,
            simulationContext: Optional(SimulationContext(
                additionalPromptText: Optional("additionalPromptText"),
                persona: Optional(.casualBuddy),
                availableKnowledgeBases: Optional([]),
                variantId: Optional(EntityIdWithoutAgent(
                    type: .agent,
                    appId: "appId",
                    referenceId: "x"
                )),
                evaluateWithCharters: Optional(true),
                actionMocks: Optional([
                    SimulationActionMock(
                        actionId: EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        behavior: .fixedResponse(
                            .init(
                                effects: Optional(ActionEffects(
                                    conversationMetadata: Optional([:]),
                                    userData: Optional(UserDataEffect(

                                    ))
                                )),
                                response: "response",
                                data: Optional([
                                    "data": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ]),
                                status: Optional(.success),
                                errorMessage: Optional("errorMessage")
                            )
                        )
                    ),
                    SimulationActionMock(
                        actionId: EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        behavior: .fixedResponse(
                            .init(
                                effects: Optional(ActionEffects(
                                    conversationMetadata: Optional([:]),
                                    userData: Optional(UserDataEffect(

                                    ))
                                )),
                                response: "response",
                                data: Optional([
                                    "data": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ]),
                                status: Optional(.success),
                                errorMessage: Optional("errorMessage")
                            )
                        )
                    )
                ]),
                defaultActionBehavior: Optional(.fixedResponse(
                    .init(
                        effects: Optional(ActionEffects(
                            conversationMetadata: Optional([
                                "conversationMetadata": "conversationMetadata"
                            ]),
                            userData: Optional(UserDataEffect(
                                data: Optional([:])
                            ))
                        )),
                        response: "response",
                        data: Optional([
                            "data": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        status: Optional(.success),
                        errorMessage: Optional("errorMessage")
                    )
                ))
            )),
            executionMode: .live,
            relatedEntities: Optional([
                .spawnFrom: [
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
                ]
            ]),
            conversationMode: Optional(.voice),
            variantId: Optional(EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ))
        )
        let response = try await client.conversation.appendNewMessages(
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
            ],
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ask1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "conversationId": {
                    "referenceId": "conversation-0",
                    "appId": "myapp",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "CONVERSATION"
                  },
                  "audience": {
                    "type": "allUsers"
                  },
                  "deleted": false,
                  "open": false,
                  "llmEnabled": true,
                  "executionMode": "LIVE",
                  "conversationMode": "TEXT",
                  "analysis": {
                    "resolutionStatus": "RESOLVED",
                    "sentiment": "POSITIVE",
                    "resolvedByMaven": true
                  },
                  "summary": {
                    "actionIds": [],
                    "incompleteActionIds": [],
                    "matchedCharterIds": [],
                    "matchedCharterNames": [],
                    "matchedSegmentedCharterNames": [],
                    "insertCount": 0,
                    "thumbsUpCount": 0,
                    "thumbsDownCount": 0,
                    "handoffCount": 0,
                    "userMessageCount": 1,
                    "botMessageCount": 1,
                    "humanAgents": [],
                    "humanAgentsWithInserts": [],
                    "users": [],
                    "userIdentifiers": [],
                    "involvedAppIds": [
                      "myapp"
                    ]
                  },
                  "metadata": {},
                  "allMetadata": {},
                  "attachments": [],
                  "messages": [
                    {
                      "type": "user",
                      "userMessageType": "USER",
                      "conversationMessageId": {
                        "referenceId": "message-0",
                        "appId": "myapp",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "CONVERSATION_MESSAGE"
                      },
                      "status": "UNKNOWN",
                      "userId": {
                        "referenceId": "user-0"
                      },
                      "text": "How do I reset my password?",
                      "attachments": [
                        {
                          "url": "https://example.com/attachment-0",
                          "type": "image/png",
                          "status": "ACCEPTED",
                          "sizeBytes": 1234
                        }
                      ]
                    },
                    {
                      "type": "bot",
                      "botMessageType": "BOT_RESPONSE",
                      "conversationMessageId": {
                        "referenceId": "message-1",
                        "appId": "myapp",
                        "organizationId": "acme",
                        "agentId": "support",
                        "type": "CONVERSATION_MESSAGE"
                      },
                      "status": "SENT",
                      "responses": [
                        {
                          "type": "text",
                          "text": "Hi! Go to acme.com/reset-password"
                        }
                      ],
                      "metadata": {
                        "followupQuestions": [
                          "What if I did not get the reset email?"
                        ],
                        "sources": []
                      }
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
        let expectedResponse = ConversationResponse(
            conversationId: EntityId(
                referenceId: "conversation-0",
                appId: "myapp",
                organizationId: "acme",
                agentId: "support",
                type: .conversation
            ),
            audience: .allUsers(
                .init(

                )
            ),
            deleted: false,
            open: false,
            llmEnabled: true,
            executionMode: .live,
            conversationMode: Optional(.text),
            analysis: ConversationAnalysis(
                resolutionStatus: Optional(.resolved),
                sentiment: Optional(.positive),
                resolvedByMaven: Optional(true)
            ),
            summary: ConversationSummary(
                actionIds: [],
                incompleteActionIds: [],
                matchedCharterIds: [],
                matchedCharterNames: [],
                matchedSegmentedCharterNames: [],
                insertCount: 0,
                thumbsUpCount: 0,
                thumbsDownCount: 0,
                handoffCount: 0,
                userMessageCount: 1,
                botMessageCount: 1,
                humanAgents: [],
                humanAgentsWithInserts: [],
                users: [],
                userIdentifiers: [],
                involvedAppIds: []
            ),
            metadata: Optional([:]),
            allMetadata: [:],
            attachments: [],
            messages: [
                .user(
                    .init(
                        userMessageType: .user,
                        conversationMessageId: EntityId(
                            referenceId: "message-0",
                            appId: "myapp",
                            organizationId: "acme",
                            agentId: "support",
                            type: .conversationMessage
                        ),
                        status: .unknown,
                        userId: EntityIdBase(
                            referenceId: "user-0"
                        ),
                        text: "How do I reset my password?",
                        attachments: [
                            AttachmentResponse(
                                url: Optional("https://example.com/attachment-0"),
                                type: "image/png",
                                status: .accepted,
                                sizeBytes: Optional(1234)
                            )
                        ]
                    )
                ),
                .bot(
                    .init(
                        botMessageType: .botResponse,
                        conversationMessageId: EntityId(
                            referenceId: "message-1",
                            appId: "myapp",
                            organizationId: "acme",
                            agentId: "support",
                            type: .conversationMessage
                        ),
                        status: .sent,
                        responses: [
                            .text(
                                .init(
                                    text: "Hi! Go to acme.com/reset-password"
                                )
                            )
                        ],
                        metadata: BotResponseMetadata(
                            followupQuestions: [
                                "What if I did not get the reset email?"
                            ],
                            sources: []
                        )
                    )
                )
            ]
        )
        let response = try await client.conversation.ask(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func askSync1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "botMessageType": "BOT_RESPONSE",
                  "conversationMessageId": {
                    "referenceId": "message-1",
                    "appId": "myapp",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "CONVERSATION_MESSAGE"
                  },
                  "status": "SENT",
                  "responses": [
                    {
                      "type": "text",
                      "text": "Hi! Go to acme.com/reset-password"
                    }
                  ],
                  "metadata": {
                    "followupQuestions": [
                      "What if I did not get the reset email?"
                    ],
                    "sources": []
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
        let expectedResponse = BotMessage(
            botMessageType: .botResponse,
            conversationMessageId: EntityId(
                referenceId: "message-1",
                appId: "myapp",
                organizationId: "acme",
                agentId: "support",
                type: .conversationMessage
            ),
            status: .sent,
            responses: [
                .text(
                    .init(
                        text: "Hi! Go to acme.com/reset-password"
                    )
                )
            ],
            metadata: BotResponseMetadata(
                followupQuestions: [
                    "What if I did not get the reset email?"
                ],
                sources: []
            )
        )
        let response = try await client.conversation.askSync(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func connectVoice1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "token": "token",
                  "connectUrl": "connectUrl",
                  "expiresAt": "2024-01-15T09:30:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ConnectVoiceResponse(
            token: "token",
            connectUrl: "connectUrl",
            expiresAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.conversation.connectVoice(
            conversationId: "conversationId",
            request: ConnectVoiceRequest(
                protocol: .webrtc,
                userId: EntityIdBase(
                    referenceId: "x"
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func categorize1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "category": "category"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CategorizationResponse(
            category: Optional("category")
        )
        let response = try await client.conversation.categorize(
            conversationId: "conversationId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createFeedback1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "feedbackId": {
                    "referenceId": "feedback-0",
                    "appId": "myapp",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "FEEDBACK"
                  },
                  "conversationId": {
                    "referenceId": "conversation-0",
                    "appId": "myapp",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "CONVERSATION"
                  },
                  "conversationMessageId": {
                    "referenceId": "message-1",
                    "appId": "myapp",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "CONVERSATION_MESSAGE"
                  },
                  "userId": {
                    "referenceId": "user-0",
                    "appId": "myapp",
                    "organizationId": "acme",
                    "agentId": "support",
                    "type": "USER"
                  },
                  "type": "THUMBS_UP",
                  "text": "Great answer!"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Feedback(
            feedbackId: EntityId(
                referenceId: "feedback-0",
                appId: "myapp",
                organizationId: "acme",
                agentId: "support",
                type: .feedback
            ),
            conversationId: EntityId(
                referenceId: "conversation-0",
                appId: "myapp",
                organizationId: "acme",
                agentId: "support",
                type: .conversation
            ),
            conversationMessageId: EntityId(
                referenceId: "message-1",
                appId: "myapp",
                organizationId: "acme",
                agentId: "support",
                type: .conversationMessage
            ),
            userId: Optional(EntityId(
                referenceId: "user-0",
                appId: "myapp",
                organizationId: "acme",
                agentId: "support",
                type: .user
            )),
            type: .thumbsUp,
            text: Optional("Great answer!")
        )
        let response = try await client.conversation.createFeedback(
            request: FeedbackRequest(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submitActionForm1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "messages": [
                    {
                      "type": "user",
                      "conversationMessageId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "language": "language",
                      "attachments": [
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        },
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        }
                      ],
                      "agentUserId": "agentUserId",
                      "userDisplayName": "userDisplayName",
                      "status": "SENDING",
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
                      "responseState": "NOT_ASKED",
                      "timezone": "timezone",
                      "logic": {
                        "piiRedactions": [
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          },
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          }
                        ]
                      },
                      "userId": {
                        "referenceId": "x"
                      },
                      "text": "text",
                      "userMessageType": "USER",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "appMetadata": {
                        "appMetadata": "appMetadata"
                      }
                    },
                    {
                      "type": "user",
                      "conversationMessageId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "language": "language",
                      "attachments": [
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        },
                        {
                          "url": "url",
                          "sizeBytes": 1000000,
                          "status": "PENDING",
                          "type": "type",
                          "name": "name"
                        }
                      ],
                      "agentUserId": "agentUserId",
                      "userDisplayName": "userDisplayName",
                      "status": "SENDING",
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
                      "responseState": "NOT_ASKED",
                      "timezone": "timezone",
                      "logic": {
                        "piiRedactions": [
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          },
                          {
                            "category": "Name",
                            "startIndex": 1,
                            "endIndex": 1
                          }
                        ]
                      },
                      "userId": {
                        "referenceId": "x"
                      },
                      "text": "text",
                      "userMessageType": "USER",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "appMetadata": {
                        "appMetadata": "appMetadata"
                      }
                    }
                  ],
                  "attachments": [
                    {
                      "url": "url",
                      "sizeBytes": 1000000,
                      "status": "PENDING",
                      "type": "type",
                      "name": "name"
                    },
                    {
                      "url": "url",
                      "sizeBytes": 1000000,
                      "status": "PENDING",
                      "type": "type",
                      "name": "name"
                    }
                  ],
                  "audience": {
                    "type": "allUsers"
                  },
                  "responseConfig": {
                    "capabilities": [
                      "MARKDOWN",
                      "MARKDOWN"
                    ],
                    "isCopilot": true,
                    "responseLength": "SHORT",
                    "contextFilter": {
                      "scopeType": "byEntities",
                      "entities": [
                        {
                          "entityId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          "scopeEntityId": {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        }
                      ]
                    }
                  },
                  "subject": "subject",
                  "url": "url",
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
                  "tags": [
                    "tags"
                  ],
                  "metadata": {
                    "metadata": "metadata"
                  },
                  "allMetadata": {
                    "allMetadata": {
                      "allMetadata": "allMetadata"
                    }
                  },
                  "conversationId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "analysis": {
                    "userRequest": "userRequest",
                    "agentResponse": "agentResponse",
                    "resolutionStatus": "UNKNOWN",
                    "category": "category",
                    "sentiment": "POSITIVE",
                    "quality": "GOOD",
                    "qualityReason": "MISSING_KNOWLEDGE",
                    "resolvedByMaven": true,
                    "primaryLanguage": "primaryLanguage",
                    "predictedNps": 1.1,
                    "csat": 1.1,
                    "intelligentFieldValues": [
                      {
                        "fieldId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "name": "name",
                        "entityId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "value": {
                          "key": "value"
                        },
                        "confidence": 1.1,
                        "rationale": "rationale",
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
                        "fieldId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "name": "name",
                        "entityId": {
                          "organizationId": "organizationId",
                          "agentId": "agentId",
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "value": {
                          "key": "value"
                        },
                        "confidence": 1.1,
                        "rationale": "rationale",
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
                    ]
                  },
                  "summary": {
                    "actionIds": [
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "incompleteActionIds": [
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "matchedCharterIds": [
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "matchedCharterNames": [
                      "matchedCharterNames",
                      "matchedCharterNames"
                    ],
                    "matchedSegmentedCharterNames": [
                      "matchedSegmentedCharterNames",
                      "matchedSegmentedCharterNames"
                    ],
                    "insertCount": 1,
                    "thumbsUpCount": 1,
                    "thumbsDownCount": 1,
                    "handoffCount": 1,
                    "userMessageCount": 1,
                    "botMessageCount": 1,
                    "csat": 1.1,
                    "handleTime": 1000000,
                    "humanAgentResponseDelay": 1000000,
                    "humanAgents": [
                      "humanAgents",
                      "humanAgents"
                    ],
                    "humanAgentsWithInserts": [
                      "humanAgentsWithInserts",
                      "humanAgentsWithInserts"
                    ],
                    "users": [
                      "users",
                      "users"
                    ],
                    "userIdentifiers": [
                      "userIdentifiers",
                      "userIdentifiers"
                    ],
                    "lastUserMessage": "lastUserMessage",
                    "lastBotMessage": "lastBotMessage",
                    "involvedAppIds": [
                      "involvedAppIds"
                    ]
                  },
                  "deleted": true,
                  "open": true,
                  "llmEnabled": true,
                  "simulationContext": {
                    "additionalPromptText": "additionalPromptText",
                    "persona": "CASUAL_BUDDY",
                    "availableKnowledgeBases": [
                      {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    ],
                    "variantId": {
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "evaluateWithCharters": true,
                    "actionMocks": [
                      {
                        "actionId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "behavior": {
                          "type": "fixedResponse",
                          "effects": {
                            "conversationMetadata": {},
                            "userData": {}
                          },
                          "response": "response",
                          "data": {
                            "data": {
                              "key": "value"
                            }
                          },
                          "status": "SUCCESS",
                          "errorMessage": "errorMessage"
                        }
                      },
                      {
                        "actionId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "behavior": {
                          "type": "fixedResponse",
                          "effects": {
                            "conversationMetadata": {},
                            "userData": {}
                          },
                          "response": "response",
                          "data": {
                            "data": {
                              "key": "value"
                            }
                          },
                          "status": "SUCCESS",
                          "errorMessage": "errorMessage"
                        }
                      }
                    ],
                    "defaultActionBehavior": {
                      "type": "fixedResponse",
                      "effects": {
                        "conversationMetadata": {
                          "conversationMetadata": "conversationMetadata"
                        },
                        "userData": {
                          "data": {}
                        }
                      },
                      "response": "response",
                      "data": {
                        "data": {
                          "key": "value"
                        }
                      },
                      "status": "SUCCESS",
                      "errorMessage": "errorMessage"
                    }
                  },
                  "executionMode": "LIVE",
                  "relatedEntities": {
                    "SPAWN_FROM": [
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
                    ]
                  },
                  "conversationMode": "VOICE",
                  "variantId": {
                    "organizationId": "organizationId",
                    "agentId": "agentId",
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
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
        let expectedResponse = ConversationResponse(
            messages: [
                .user(
                    .init(
                        conversationMessageId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        language: Optional("language"),
                        attachments: [
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            ),
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            )
                        ],
                        agentUserId: Optional("agentUserId"),
                        userDisplayName: Optional("userDisplayName"),
                        status: .sending,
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
                        responseState: Optional(.notAsked),
                        timezone: Optional("timezone"),
                        logic: Optional(UserMessageLogic(
                            piiRedactions: Optional([
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                ),
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                )
                            ])
                        )),
                        userId: EntityIdBase(
                            referenceId: "x"
                        ),
                        text: "text",
                        userMessageType: .user,
                        createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        appMetadata: Optional([
                            "appMetadata": "appMetadata"
                        ])
                    )
                ),
                .user(
                    .init(
                        conversationMessageId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        language: Optional("language"),
                        attachments: [
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            ),
                            AttachmentResponse(
                                url: Optional("url"),
                                sizeBytes: Optional(1000000),
                                status: .pending,
                                type: "type",
                                name: Optional("name")
                            )
                        ],
                        agentUserId: Optional("agentUserId"),
                        userDisplayName: Optional("userDisplayName"),
                        status: .sending,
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
                        responseState: Optional(.notAsked),
                        timezone: Optional("timezone"),
                        logic: Optional(UserMessageLogic(
                            piiRedactions: Optional([
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                ),
                                PiiRedaction(
                                    category: .name,
                                    startIndex: 1,
                                    endIndex: 1
                                )
                            ])
                        )),
                        userId: EntityIdBase(
                            referenceId: "x"
                        ),
                        text: "text",
                        userMessageType: .user,
                        createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        appMetadata: Optional([
                            "appMetadata": "appMetadata"
                        ])
                    )
                )
            ],
            attachments: [
                AttachmentResponse(
                    url: Optional("url"),
                    sizeBytes: Optional(1000000),
                    status: .pending,
                    type: "type",
                    name: Optional("name")
                ),
                AttachmentResponse(
                    url: Optional("url"),
                    sizeBytes: Optional(1000000),
                    status: .pending,
                    type: "type",
                    name: Optional("name")
                )
            ],
            audience: .allUsers(
                .init(

                )
            ),
            responseConfig: Optional(ResponseConfig(
                capabilities: [
                    .markdown,
                    .markdown
                ],
                isCopilot: true,
                responseLength: .short,
                contextFilter: Optional(.byEntities(
                    .init(
                        entities: []
                    )
                ))
            )),
            subject: Optional("subject"),
            url: Optional("url"),
            createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
            tags: Optional([]),
            metadata: Optional([
                "metadata": "metadata"
            ]),
            allMetadata: [
                "allMetadata": [
                    "allMetadata": "allMetadata"
                ]
            ],
            conversationId: EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            analysis: ConversationAnalysis(
                userRequest: Optional("userRequest"),
                agentResponse: Optional("agentResponse"),
                resolutionStatus: Optional(.unknown),
                category: Optional("category"),
                sentiment: Optional(.positive),
                quality: Optional(.good),
                qualityReason: Optional(.missingKnowledge),
                resolvedByMaven: Optional(true),
                primaryLanguage: Optional("primaryLanguage"),
                predictedNps: Optional(1.1),
                csat: Optional(1.1),
                intelligentFieldValues: Optional([
                    IntelligentFieldValueResponse(
                        fieldId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        name: "name",
                        entityId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        value: Optional(JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )),
                        confidence: Optional(1.1),
                        rationale: Optional("rationale"),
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
                        ))
                    ),
                    IntelligentFieldValueResponse(
                        fieldId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        name: "name",
                        entityId: EntityId(
                            organizationId: "organizationId",
                            agentId: "agentId",
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        value: Optional(JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )),
                        confidence: Optional(1.1),
                        rationale: Optional("rationale"),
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
                        ))
                    )
                ])
            ),
            summary: ConversationSummary(
                actionIds: [
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                ],
                incompleteActionIds: [
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                ],
                matchedCharterIds: [
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                ],
                matchedCharterNames: [
                    "matchedCharterNames",
                    "matchedCharterNames"
                ],
                matchedSegmentedCharterNames: [
                    "matchedSegmentedCharterNames",
                    "matchedSegmentedCharterNames"
                ],
                insertCount: 1,
                thumbsUpCount: 1,
                thumbsDownCount: 1,
                handoffCount: 1,
                userMessageCount: 1,
                botMessageCount: 1,
                csat: Optional(1.1),
                handleTime: Optional(1000000),
                humanAgentResponseDelay: Optional(1000000),
                humanAgents: [
                    "humanAgents",
                    "humanAgents"
                ],
                humanAgentsWithInserts: [
                    "humanAgentsWithInserts",
                    "humanAgentsWithInserts"
                ],
                users: [
                    "users",
                    "users"
                ],
                userIdentifiers: [
                    "userIdentifiers",
                    "userIdentifiers"
                ],
                lastUserMessage: Optional("lastUserMessage"),
                lastBotMessage: Optional("lastBotMessage"),
                involvedAppIds: []
            ),
            deleted: true,
            open: true,
            llmEnabled: true,
            simulationContext: Optional(SimulationContext(
                additionalPromptText: Optional("additionalPromptText"),
                persona: Optional(.casualBuddy),
                availableKnowledgeBases: Optional([]),
                variantId: Optional(EntityIdWithoutAgent(
                    type: .agent,
                    appId: "appId",
                    referenceId: "x"
                )),
                evaluateWithCharters: Optional(true),
                actionMocks: Optional([
                    SimulationActionMock(
                        actionId: EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        behavior: .fixedResponse(
                            .init(
                                effects: Optional(ActionEffects(
                                    conversationMetadata: Optional([:]),
                                    userData: Optional(UserDataEffect(

                                    ))
                                )),
                                response: "response",
                                data: Optional([
                                    "data": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ]),
                                status: Optional(.success),
                                errorMessage: Optional("errorMessage")
                            )
                        )
                    ),
                    SimulationActionMock(
                        actionId: EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        ),
                        behavior: .fixedResponse(
                            .init(
                                effects: Optional(ActionEffects(
                                    conversationMetadata: Optional([:]),
                                    userData: Optional(UserDataEffect(

                                    ))
                                )),
                                response: "response",
                                data: Optional([
                                    "data": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ]),
                                status: Optional(.success),
                                errorMessage: Optional("errorMessage")
                            )
                        )
                    )
                ]),
                defaultActionBehavior: Optional(.fixedResponse(
                    .init(
                        effects: Optional(ActionEffects(
                            conversationMetadata: Optional([
                                "conversationMetadata": "conversationMetadata"
                            ]),
                            userData: Optional(UserDataEffect(
                                data: Optional([:])
                            ))
                        )),
                        response: "response",
                        data: Optional([
                            "data": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]),
                        status: Optional(.success),
                        errorMessage: Optional("errorMessage")
                    )
                ))
            )),
            executionMode: .live,
            relatedEntities: Optional([
                .spawnFrom: [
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
                ]
            ]),
            conversationMode: Optional(.voice),
            variantId: Optional(EntityId(
                organizationId: "organizationId",
                agentId: "agentId",
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ))
        )
        let response = try await client.conversation.submitActionForm(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func addConversationMetadata1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "string": "string"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            "string": "string"
        ]
        let response = try await client.conversation.addConversationMetadata(
            conversationId: "conversationId",
            request: [
                "string": "string"
            ],
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateConversationMetadata1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "metadata": {
                    "myapp": {
                      "key": "newValue"
                    },
                    "conversation-owning-app": {
                      "existingKey": "existingValue"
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
        let expectedResponse = ConversationMetadata(
            metadata: [
                "myapp": [
                    "key": "newValue"
                ], 
                "conversation-owning-app": [
                    "existingKey": "existingValue"
                ]
            ]
        )
        let response = try await client.conversation.updateConversationMetadata(
            conversationId: "conversation-0",
            request: UpdateMetadataRequest(
                appId: "conversation-owning-app",
                values: [
                    "key": "newValue"
                ]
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
                  "conversations": [
                    {
                      "responseConfig": {
                        "capabilities": [
                          "MARKDOWN",
                          "MARKDOWN"
                        ],
                        "isCopilot": true,
                        "responseLength": "SHORT",
                        "contextFilter": {
                          "scopeType": "byEntities",
                          "entities": [
                            {
                              "entityId": {
                                "organizationId": "organizationId",
                                "agentId": "agentId",
                                "type": "AGENT",
                                "appId": "appId",
                                "referenceId": "x"
                              }
                            }
                          ]
                        }
                      },
                      "subject": "subject",
                      "url": "url",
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
                      "tags": [
                        "tags"
                      ],
                      "metadata": {
                        "metadata": "metadata"
                      },
                      "allMetadata": {
                        "allMetadata": {
                          "allMetadata": "allMetadata"
                        }
                      },
                      "conversationId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "analysis": {
                        "userRequest": "userRequest",
                        "agentResponse": "agentResponse",
                        "resolutionStatus": "UNKNOWN",
                        "category": "category",
                        "sentiment": "POSITIVE",
                        "quality": "GOOD",
                        "qualityReason": "MISSING_KNOWLEDGE",
                        "resolvedByMaven": true,
                        "primaryLanguage": "primaryLanguage",
                        "predictedNps": 1.1,
                        "csat": 1.1,
                        "intelligentFieldValues": [
                          {
                            "fieldId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "entityId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "value": {
                              "key": "value"
                            },
                            "confidence": 1.1,
                            "rationale": "rationale",
                            "createdAt": "2024-01-15T09:30:00Z",
                            "createdBy": {
                              "name": "name",
                              "actingAppId": "actingAppId"
                            }
                          },
                          {
                            "fieldId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "entityId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "value": {
                              "key": "value"
                            },
                            "confidence": 1.1,
                            "rationale": "rationale",
                            "createdAt": "2024-01-15T09:30:00Z",
                            "createdBy": {
                              "name": "name",
                              "actingAppId": "actingAppId"
                            }
                          }
                        ]
                      },
                      "summary": {
                        "actionIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "incompleteActionIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "matchedCharterIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "matchedCharterNames": [
                          "matchedCharterNames",
                          "matchedCharterNames"
                        ],
                        "matchedSegmentedCharterNames": [
                          "matchedSegmentedCharterNames",
                          "matchedSegmentedCharterNames"
                        ],
                        "insertCount": 1,
                        "thumbsUpCount": 1,
                        "thumbsDownCount": 1,
                        "handoffCount": 1,
                        "userMessageCount": 1,
                        "botMessageCount": 1,
                        "csat": 1.1,
                        "handleTime": 1000000,
                        "humanAgentResponseDelay": 1000000,
                        "humanAgents": [
                          "humanAgents",
                          "humanAgents"
                        ],
                        "humanAgentsWithInserts": [
                          "humanAgentsWithInserts",
                          "humanAgentsWithInserts"
                        ],
                        "users": [
                          "users",
                          "users"
                        ],
                        "userIdentifiers": [
                          "userIdentifiers",
                          "userIdentifiers"
                        ],
                        "lastUserMessage": "lastUserMessage",
                        "lastBotMessage": "lastBotMessage",
                        "involvedAppIds": [
                          "involvedAppIds"
                        ]
                      },
                      "deleted": true,
                      "open": true,
                      "llmEnabled": true,
                      "simulationContext": {
                        "additionalPromptText": "additionalPromptText",
                        "persona": "CASUAL_BUDDY",
                        "availableKnowledgeBases": [
                          {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "variantId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "evaluateWithCharters": true,
                        "actionMocks": [
                          {
                            "actionId": {
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "behavior": {
                              "type": "fixedResponse",
                              "effects": {},
                              "response": "response",
                              "data": {},
                              "status": "SUCCESS",
                              "errorMessage": "errorMessage"
                            }
                          },
                          {
                            "actionId": {
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "behavior": {
                              "type": "fixedResponse",
                              "effects": {},
                              "response": "response",
                              "data": {},
                              "status": "SUCCESS",
                              "errorMessage": "errorMessage"
                            }
                          }
                        ],
                        "defaultActionBehavior": {
                          "type": "fixedResponse",
                          "effects": {
                            "conversationMetadata": {},
                            "userData": {}
                          },
                          "response": "response",
                          "data": {
                            "data": {
                              "key": "value"
                            }
                          },
                          "status": "SUCCESS",
                          "errorMessage": "errorMessage"
                        }
                      },
                      "executionMode": "LIVE",
                      "relatedEntities": {
                        "SPAWN_FROM": [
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
                        ]
                      },
                      "conversationMode": "VOICE",
                      "variantId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    },
                    {
                      "responseConfig": {
                        "capabilities": [
                          "MARKDOWN",
                          "MARKDOWN"
                        ],
                        "isCopilot": true,
                        "responseLength": "SHORT",
                        "contextFilter": {
                          "scopeType": "byEntities",
                          "entities": [
                            {
                              "entityId": {
                                "organizationId": "organizationId",
                                "agentId": "agentId",
                                "type": "AGENT",
                                "appId": "appId",
                                "referenceId": "x"
                              }
                            }
                          ]
                        }
                      },
                      "subject": "subject",
                      "url": "url",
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
                      "tags": [
                        "tags"
                      ],
                      "metadata": {
                        "metadata": "metadata"
                      },
                      "allMetadata": {
                        "allMetadata": {
                          "allMetadata": "allMetadata"
                        }
                      },
                      "conversationId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "analysis": {
                        "userRequest": "userRequest",
                        "agentResponse": "agentResponse",
                        "resolutionStatus": "UNKNOWN",
                        "category": "category",
                        "sentiment": "POSITIVE",
                        "quality": "GOOD",
                        "qualityReason": "MISSING_KNOWLEDGE",
                        "resolvedByMaven": true,
                        "primaryLanguage": "primaryLanguage",
                        "predictedNps": 1.1,
                        "csat": 1.1,
                        "intelligentFieldValues": [
                          {
                            "fieldId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "entityId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "value": {
                              "key": "value"
                            },
                            "confidence": 1.1,
                            "rationale": "rationale",
                            "createdAt": "2024-01-15T09:30:00Z",
                            "createdBy": {
                              "name": "name",
                              "actingAppId": "actingAppId"
                            }
                          },
                          {
                            "fieldId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "entityId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "value": {
                              "key": "value"
                            },
                            "confidence": 1.1,
                            "rationale": "rationale",
                            "createdAt": "2024-01-15T09:30:00Z",
                            "createdBy": {
                              "name": "name",
                              "actingAppId": "actingAppId"
                            }
                          }
                        ]
                      },
                      "summary": {
                        "actionIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "incompleteActionIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "matchedCharterIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "matchedCharterNames": [
                          "matchedCharterNames",
                          "matchedCharterNames"
                        ],
                        "matchedSegmentedCharterNames": [
                          "matchedSegmentedCharterNames",
                          "matchedSegmentedCharterNames"
                        ],
                        "insertCount": 1,
                        "thumbsUpCount": 1,
                        "thumbsDownCount": 1,
                        "handoffCount": 1,
                        "userMessageCount": 1,
                        "botMessageCount": 1,
                        "csat": 1.1,
                        "handleTime": 1000000,
                        "humanAgentResponseDelay": 1000000,
                        "humanAgents": [
                          "humanAgents",
                          "humanAgents"
                        ],
                        "humanAgentsWithInserts": [
                          "humanAgentsWithInserts",
                          "humanAgentsWithInserts"
                        ],
                        "users": [
                          "users",
                          "users"
                        ],
                        "userIdentifiers": [
                          "userIdentifiers",
                          "userIdentifiers"
                        ],
                        "lastUserMessage": "lastUserMessage",
                        "lastBotMessage": "lastBotMessage",
                        "involvedAppIds": [
                          "involvedAppIds"
                        ]
                      },
                      "deleted": true,
                      "open": true,
                      "llmEnabled": true,
                      "simulationContext": {
                        "additionalPromptText": "additionalPromptText",
                        "persona": "CASUAL_BUDDY",
                        "availableKnowledgeBases": [
                          {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "variantId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "evaluateWithCharters": true,
                        "actionMocks": [
                          {
                            "actionId": {
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "behavior": {
                              "type": "fixedResponse",
                              "effects": {},
                              "response": "response",
                              "data": {},
                              "status": "SUCCESS",
                              "errorMessage": "errorMessage"
                            }
                          },
                          {
                            "actionId": {
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "behavior": {
                              "type": "fixedResponse",
                              "effects": {},
                              "response": "response",
                              "data": {},
                              "status": "SUCCESS",
                              "errorMessage": "errorMessage"
                            }
                          }
                        ],
                        "defaultActionBehavior": {
                          "type": "fixedResponse",
                          "effects": {
                            "conversationMetadata": {},
                            "userData": {}
                          },
                          "response": "response",
                          "data": {
                            "data": {
                              "key": "value"
                            }
                          },
                          "status": "SUCCESS",
                          "errorMessage": "errorMessage"
                        }
                      },
                      "executionMode": "LIVE",
                      "relatedEntities": {
                        "SPAWN_FROM": [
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
                        ]
                      },
                      "conversationMode": "VOICE",
                      "variantId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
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
        let expectedResponse = ConversationsResponse(
            conversations: [
                ConversationPreview(
                    responseConfig: Optional(ResponseConfig(
                        capabilities: [
                            .markdown,
                            .markdown
                        ],
                        isCopilot: true,
                        responseLength: .short,
                        contextFilter: Optional(.byEntities(
                            .init(
                                entities: []
                            )
                        ))
                    )),
                    subject: Optional("subject"),
                    url: Optional("url"),
                    createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
                    tags: Optional([]),
                    metadata: Optional([
                        "metadata": "metadata"
                    ]),
                    allMetadata: [
                        "allMetadata": [
                            "allMetadata": "allMetadata"
                        ]
                    ],
                    conversationId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    analysis: ConversationAnalysis(
                        userRequest: Optional("userRequest"),
                        agentResponse: Optional("agentResponse"),
                        resolutionStatus: Optional(.unknown),
                        category: Optional("category"),
                        sentiment: Optional(.positive),
                        quality: Optional(.good),
                        qualityReason: Optional(.missingKnowledge),
                        resolvedByMaven: Optional(true),
                        primaryLanguage: Optional("primaryLanguage"),
                        predictedNps: Optional(1.1),
                        csat: Optional(1.1),
                        intelligentFieldValues: Optional([
                            IntelligentFieldValueResponse(
                                fieldId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                name: "name",
                                entityId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                value: Optional(JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )),
                                confidence: Optional(1.1),
                                rationale: Optional("rationale"),
                                createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                                createdBy: Optional(ChangeAuthor(
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                ))
                            ),
                            IntelligentFieldValueResponse(
                                fieldId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                name: "name",
                                entityId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                value: Optional(JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )),
                                confidence: Optional(1.1),
                                rationale: Optional("rationale"),
                                createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                                createdBy: Optional(ChangeAuthor(
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                ))
                            )
                        ])
                    ),
                    summary: ConversationSummary(
                        actionIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        incompleteActionIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        matchedCharterIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        matchedCharterNames: [
                            "matchedCharterNames",
                            "matchedCharterNames"
                        ],
                        matchedSegmentedCharterNames: [
                            "matchedSegmentedCharterNames",
                            "matchedSegmentedCharterNames"
                        ],
                        insertCount: 1,
                        thumbsUpCount: 1,
                        thumbsDownCount: 1,
                        handoffCount: 1,
                        userMessageCount: 1,
                        botMessageCount: 1,
                        csat: Optional(1.1),
                        handleTime: Optional(1000000),
                        humanAgentResponseDelay: Optional(1000000),
                        humanAgents: [
                            "humanAgents",
                            "humanAgents"
                        ],
                        humanAgentsWithInserts: [
                            "humanAgentsWithInserts",
                            "humanAgentsWithInserts"
                        ],
                        users: [
                            "users",
                            "users"
                        ],
                        userIdentifiers: [
                            "userIdentifiers",
                            "userIdentifiers"
                        ],
                        lastUserMessage: Optional("lastUserMessage"),
                        lastBotMessage: Optional("lastBotMessage"),
                        involvedAppIds: []
                    ),
                    deleted: true,
                    open: true,
                    llmEnabled: true,
                    simulationContext: Optional(SimulationContext(
                        additionalPromptText: Optional("additionalPromptText"),
                        persona: Optional(.casualBuddy),
                        availableKnowledgeBases: Optional([]),
                        variantId: Optional(EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        )),
                        evaluateWithCharters: Optional(true),
                        actionMocks: Optional([
                            SimulationActionMock(
                                actionId: EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                behavior: .fixedResponse(
                                    .init(
                                        effects: Optional(ActionEffects(

                                        )),
                                        response: "response",
                                        data: Optional([:]),
                                        status: Optional(.success),
                                        errorMessage: Optional("errorMessage")
                                    )
                                )
                            ),
                            SimulationActionMock(
                                actionId: EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                behavior: .fixedResponse(
                                    .init(
                                        effects: Optional(ActionEffects(

                                        )),
                                        response: "response",
                                        data: Optional([:]),
                                        status: Optional(.success),
                                        errorMessage: Optional("errorMessage")
                                    )
                                )
                            )
                        ]),
                        defaultActionBehavior: Optional(.fixedResponse(
                            .init(
                                effects: Optional(ActionEffects(
                                    conversationMetadata: Optional([:]),
                                    userData: Optional(UserDataEffect(

                                    ))
                                )),
                                response: "response",
                                data: Optional([
                                    "data": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ]),
                                status: Optional(.success),
                                errorMessage: Optional("errorMessage")
                            )
                        ))
                    )),
                    executionMode: .live,
                    relatedEntities: Optional([
                        .spawnFrom: [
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
                        ]
                    ]),
                    conversationMode: Optional(.voice),
                    variantId: Optional(EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ))
                ),
                ConversationPreview(
                    responseConfig: Optional(ResponseConfig(
                        capabilities: [
                            .markdown,
                            .markdown
                        ],
                        isCopilot: true,
                        responseLength: .short,
                        contextFilter: Optional(.byEntities(
                            .init(
                                entities: []
                            )
                        ))
                    )),
                    subject: Optional("subject"),
                    url: Optional("url"),
                    createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
                    tags: Optional([]),
                    metadata: Optional([
                        "metadata": "metadata"
                    ]),
                    allMetadata: [
                        "allMetadata": [
                            "allMetadata": "allMetadata"
                        ]
                    ],
                    conversationId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    analysis: ConversationAnalysis(
                        userRequest: Optional("userRequest"),
                        agentResponse: Optional("agentResponse"),
                        resolutionStatus: Optional(.unknown),
                        category: Optional("category"),
                        sentiment: Optional(.positive),
                        quality: Optional(.good),
                        qualityReason: Optional(.missingKnowledge),
                        resolvedByMaven: Optional(true),
                        primaryLanguage: Optional("primaryLanguage"),
                        predictedNps: Optional(1.1),
                        csat: Optional(1.1),
                        intelligentFieldValues: Optional([
                            IntelligentFieldValueResponse(
                                fieldId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                name: "name",
                                entityId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                value: Optional(JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )),
                                confidence: Optional(1.1),
                                rationale: Optional("rationale"),
                                createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                                createdBy: Optional(ChangeAuthor(
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                ))
                            ),
                            IntelligentFieldValueResponse(
                                fieldId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                name: "name",
                                entityId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                value: Optional(JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )),
                                confidence: Optional(1.1),
                                rationale: Optional("rationale"),
                                createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                                createdBy: Optional(ChangeAuthor(
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                ))
                            )
                        ])
                    ),
                    summary: ConversationSummary(
                        actionIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        incompleteActionIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        matchedCharterIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        matchedCharterNames: [
                            "matchedCharterNames",
                            "matchedCharterNames"
                        ],
                        matchedSegmentedCharterNames: [
                            "matchedSegmentedCharterNames",
                            "matchedSegmentedCharterNames"
                        ],
                        insertCount: 1,
                        thumbsUpCount: 1,
                        thumbsDownCount: 1,
                        handoffCount: 1,
                        userMessageCount: 1,
                        botMessageCount: 1,
                        csat: Optional(1.1),
                        handleTime: Optional(1000000),
                        humanAgentResponseDelay: Optional(1000000),
                        humanAgents: [
                            "humanAgents",
                            "humanAgents"
                        ],
                        humanAgentsWithInserts: [
                            "humanAgentsWithInserts",
                            "humanAgentsWithInserts"
                        ],
                        users: [
                            "users",
                            "users"
                        ],
                        userIdentifiers: [
                            "userIdentifiers",
                            "userIdentifiers"
                        ],
                        lastUserMessage: Optional("lastUserMessage"),
                        lastBotMessage: Optional("lastBotMessage"),
                        involvedAppIds: []
                    ),
                    deleted: true,
                    open: true,
                    llmEnabled: true,
                    simulationContext: Optional(SimulationContext(
                        additionalPromptText: Optional("additionalPromptText"),
                        persona: Optional(.casualBuddy),
                        availableKnowledgeBases: Optional([]),
                        variantId: Optional(EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        )),
                        evaluateWithCharters: Optional(true),
                        actionMocks: Optional([
                            SimulationActionMock(
                                actionId: EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                behavior: .fixedResponse(
                                    .init(
                                        effects: Optional(ActionEffects(

                                        )),
                                        response: "response",
                                        data: Optional([:]),
                                        status: Optional(.success),
                                        errorMessage: Optional("errorMessage")
                                    )
                                )
                            ),
                            SimulationActionMock(
                                actionId: EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                behavior: .fixedResponse(
                                    .init(
                                        effects: Optional(ActionEffects(

                                        )),
                                        response: "response",
                                        data: Optional([:]),
                                        status: Optional(.success),
                                        errorMessage: Optional("errorMessage")
                                    )
                                )
                            )
                        ]),
                        defaultActionBehavior: Optional(.fixedResponse(
                            .init(
                                effects: Optional(ActionEffects(
                                    conversationMetadata: Optional([:]),
                                    userData: Optional(UserDataEffect(

                                    ))
                                )),
                                response: "response",
                                data: Optional([
                                    "data": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ]),
                                status: Optional(.success),
                                errorMessage: Optional("errorMessage")
                            )
                        ))
                    )),
                    executionMode: .live,
                    relatedEntities: Optional([
                        .spawnFrom: [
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
                        ]
                    ]),
                    conversationMode: Optional(.voice),
                    variantId: Optional(EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ))
                )
            ],
            number: 1,
            size: 1,
            totalElements: 1000000,
            totalPages: 1
        )
        let response = try await client.conversation.search(
            request: ConversationsSearchRequest(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func searchCursor1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "conversations": [
                    {
                      "responseConfig": {
                        "capabilities": [
                          "MARKDOWN",
                          "MARKDOWN"
                        ],
                        "isCopilot": true,
                        "responseLength": "SHORT",
                        "contextFilter": {
                          "scopeType": "byEntities",
                          "entities": [
                            {
                              "entityId": {
                                "organizationId": "organizationId",
                                "agentId": "agentId",
                                "type": "AGENT",
                                "appId": "appId",
                                "referenceId": "x"
                              }
                            }
                          ]
                        }
                      },
                      "subject": "subject",
                      "url": "url",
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
                      "tags": [
                        "tags"
                      ],
                      "metadata": {
                        "metadata": "metadata"
                      },
                      "allMetadata": {
                        "allMetadata": {
                          "allMetadata": "allMetadata"
                        }
                      },
                      "conversationId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "analysis": {
                        "userRequest": "userRequest",
                        "agentResponse": "agentResponse",
                        "resolutionStatus": "UNKNOWN",
                        "category": "category",
                        "sentiment": "POSITIVE",
                        "quality": "GOOD",
                        "qualityReason": "MISSING_KNOWLEDGE",
                        "resolvedByMaven": true,
                        "primaryLanguage": "primaryLanguage",
                        "predictedNps": 1.1,
                        "csat": 1.1,
                        "intelligentFieldValues": [
                          {
                            "fieldId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "entityId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "value": {
                              "key": "value"
                            },
                            "confidence": 1.1,
                            "rationale": "rationale",
                            "createdAt": "2024-01-15T09:30:00Z",
                            "createdBy": {
                              "name": "name",
                              "actingAppId": "actingAppId"
                            }
                          },
                          {
                            "fieldId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "entityId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "value": {
                              "key": "value"
                            },
                            "confidence": 1.1,
                            "rationale": "rationale",
                            "createdAt": "2024-01-15T09:30:00Z",
                            "createdBy": {
                              "name": "name",
                              "actingAppId": "actingAppId"
                            }
                          }
                        ]
                      },
                      "summary": {
                        "actionIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "incompleteActionIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "matchedCharterIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "matchedCharterNames": [
                          "matchedCharterNames",
                          "matchedCharterNames"
                        ],
                        "matchedSegmentedCharterNames": [
                          "matchedSegmentedCharterNames",
                          "matchedSegmentedCharterNames"
                        ],
                        "insertCount": 1,
                        "thumbsUpCount": 1,
                        "thumbsDownCount": 1,
                        "handoffCount": 1,
                        "userMessageCount": 1,
                        "botMessageCount": 1,
                        "csat": 1.1,
                        "handleTime": 1000000,
                        "humanAgentResponseDelay": 1000000,
                        "humanAgents": [
                          "humanAgents",
                          "humanAgents"
                        ],
                        "humanAgentsWithInserts": [
                          "humanAgentsWithInserts",
                          "humanAgentsWithInserts"
                        ],
                        "users": [
                          "users",
                          "users"
                        ],
                        "userIdentifiers": [
                          "userIdentifiers",
                          "userIdentifiers"
                        ],
                        "lastUserMessage": "lastUserMessage",
                        "lastBotMessage": "lastBotMessage",
                        "involvedAppIds": [
                          "involvedAppIds"
                        ]
                      },
                      "deleted": true,
                      "open": true,
                      "llmEnabled": true,
                      "simulationContext": {
                        "additionalPromptText": "additionalPromptText",
                        "persona": "CASUAL_BUDDY",
                        "availableKnowledgeBases": [
                          {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "variantId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "evaluateWithCharters": true,
                        "actionMocks": [
                          {
                            "actionId": {
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "behavior": {
                              "type": "fixedResponse",
                              "effects": {},
                              "response": "response",
                              "data": {},
                              "status": "SUCCESS",
                              "errorMessage": "errorMessage"
                            }
                          },
                          {
                            "actionId": {
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "behavior": {
                              "type": "fixedResponse",
                              "effects": {},
                              "response": "response",
                              "data": {},
                              "status": "SUCCESS",
                              "errorMessage": "errorMessage"
                            }
                          }
                        ],
                        "defaultActionBehavior": {
                          "type": "fixedResponse",
                          "effects": {
                            "conversationMetadata": {},
                            "userData": {}
                          },
                          "response": "response",
                          "data": {
                            "data": {
                              "key": "value"
                            }
                          },
                          "status": "SUCCESS",
                          "errorMessage": "errorMessage"
                        }
                      },
                      "executionMode": "LIVE",
                      "relatedEntities": {
                        "SPAWN_FROM": [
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
                        ]
                      },
                      "conversationMode": "VOICE",
                      "variantId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    },
                    {
                      "responseConfig": {
                        "capabilities": [
                          "MARKDOWN",
                          "MARKDOWN"
                        ],
                        "isCopilot": true,
                        "responseLength": "SHORT",
                        "contextFilter": {
                          "scopeType": "byEntities",
                          "entities": [
                            {
                              "entityId": {
                                "organizationId": "organizationId",
                                "agentId": "agentId",
                                "type": "AGENT",
                                "appId": "appId",
                                "referenceId": "x"
                              }
                            }
                          ]
                        }
                      },
                      "subject": "subject",
                      "url": "url",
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
                      "tags": [
                        "tags"
                      ],
                      "metadata": {
                        "metadata": "metadata"
                      },
                      "allMetadata": {
                        "allMetadata": {
                          "allMetadata": "allMetadata"
                        }
                      },
                      "conversationId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "analysis": {
                        "userRequest": "userRequest",
                        "agentResponse": "agentResponse",
                        "resolutionStatus": "UNKNOWN",
                        "category": "category",
                        "sentiment": "POSITIVE",
                        "quality": "GOOD",
                        "qualityReason": "MISSING_KNOWLEDGE",
                        "resolvedByMaven": true,
                        "primaryLanguage": "primaryLanguage",
                        "predictedNps": 1.1,
                        "csat": 1.1,
                        "intelligentFieldValues": [
                          {
                            "fieldId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "entityId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "value": {
                              "key": "value"
                            },
                            "confidence": 1.1,
                            "rationale": "rationale",
                            "createdAt": "2024-01-15T09:30:00Z",
                            "createdBy": {
                              "name": "name",
                              "actingAppId": "actingAppId"
                            }
                          },
                          {
                            "fieldId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "name": "name",
                            "entityId": {
                              "organizationId": "organizationId",
                              "agentId": "agentId",
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "value": {
                              "key": "value"
                            },
                            "confidence": 1.1,
                            "rationale": "rationale",
                            "createdAt": "2024-01-15T09:30:00Z",
                            "createdBy": {
                              "name": "name",
                              "actingAppId": "actingAppId"
                            }
                          }
                        ]
                      },
                      "summary": {
                        "actionIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "incompleteActionIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "matchedCharterIds": [
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          },
                          {
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "matchedCharterNames": [
                          "matchedCharterNames",
                          "matchedCharterNames"
                        ],
                        "matchedSegmentedCharterNames": [
                          "matchedSegmentedCharterNames",
                          "matchedSegmentedCharterNames"
                        ],
                        "insertCount": 1,
                        "thumbsUpCount": 1,
                        "thumbsDownCount": 1,
                        "handoffCount": 1,
                        "userMessageCount": 1,
                        "botMessageCount": 1,
                        "csat": 1.1,
                        "handleTime": 1000000,
                        "humanAgentResponseDelay": 1000000,
                        "humanAgents": [
                          "humanAgents",
                          "humanAgents"
                        ],
                        "humanAgentsWithInserts": [
                          "humanAgentsWithInserts",
                          "humanAgentsWithInserts"
                        ],
                        "users": [
                          "users",
                          "users"
                        ],
                        "userIdentifiers": [
                          "userIdentifiers",
                          "userIdentifiers"
                        ],
                        "lastUserMessage": "lastUserMessage",
                        "lastBotMessage": "lastBotMessage",
                        "involvedAppIds": [
                          "involvedAppIds"
                        ]
                      },
                      "deleted": true,
                      "open": true,
                      "llmEnabled": true,
                      "simulationContext": {
                        "additionalPromptText": "additionalPromptText",
                        "persona": "CASUAL_BUDDY",
                        "availableKnowledgeBases": [
                          {
                            "organizationId": "organizationId",
                            "agentId": "agentId",
                            "type": "AGENT",
                            "appId": "appId",
                            "referenceId": "x"
                          }
                        ],
                        "variantId": {
                          "type": "AGENT",
                          "appId": "appId",
                          "referenceId": "x"
                        },
                        "evaluateWithCharters": true,
                        "actionMocks": [
                          {
                            "actionId": {
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "behavior": {
                              "type": "fixedResponse",
                              "effects": {},
                              "response": "response",
                              "data": {},
                              "status": "SUCCESS",
                              "errorMessage": "errorMessage"
                            }
                          },
                          {
                            "actionId": {
                              "type": "AGENT",
                              "appId": "appId",
                              "referenceId": "x"
                            },
                            "behavior": {
                              "type": "fixedResponse",
                              "effects": {},
                              "response": "response",
                              "data": {},
                              "status": "SUCCESS",
                              "errorMessage": "errorMessage"
                            }
                          }
                        ],
                        "defaultActionBehavior": {
                          "type": "fixedResponse",
                          "effects": {
                            "conversationMetadata": {},
                            "userData": {}
                          },
                          "response": "response",
                          "data": {
                            "data": {
                              "key": "value"
                            }
                          },
                          "status": "SUCCESS",
                          "errorMessage": "errorMessage"
                        }
                      },
                      "executionMode": "LIVE",
                      "relatedEntities": {
                        "SPAWN_FROM": [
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
                        ]
                      },
                      "conversationMode": "VOICE",
                      "variantId": {
                        "organizationId": "organizationId",
                        "agentId": "agentId",
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    }
                  ],
                  "totalElements": 1000000,
                  "nextCursor": "nextCursor"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ConversationsCursorSearchResponse(
            conversations: [
                ConversationPreview(
                    responseConfig: Optional(ResponseConfig(
                        capabilities: [
                            .markdown,
                            .markdown
                        ],
                        isCopilot: true,
                        responseLength: .short,
                        contextFilter: Optional(.byEntities(
                            .init(
                                entities: []
                            )
                        ))
                    )),
                    subject: Optional("subject"),
                    url: Optional("url"),
                    createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
                    tags: Optional([]),
                    metadata: Optional([
                        "metadata": "metadata"
                    ]),
                    allMetadata: [
                        "allMetadata": [
                            "allMetadata": "allMetadata"
                        ]
                    ],
                    conversationId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    analysis: ConversationAnalysis(
                        userRequest: Optional("userRequest"),
                        agentResponse: Optional("agentResponse"),
                        resolutionStatus: Optional(.unknown),
                        category: Optional("category"),
                        sentiment: Optional(.positive),
                        quality: Optional(.good),
                        qualityReason: Optional(.missingKnowledge),
                        resolvedByMaven: Optional(true),
                        primaryLanguage: Optional("primaryLanguage"),
                        predictedNps: Optional(1.1),
                        csat: Optional(1.1),
                        intelligentFieldValues: Optional([
                            IntelligentFieldValueResponse(
                                fieldId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                name: "name",
                                entityId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                value: Optional(JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )),
                                confidence: Optional(1.1),
                                rationale: Optional("rationale"),
                                createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                                createdBy: Optional(ChangeAuthor(
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                ))
                            ),
                            IntelligentFieldValueResponse(
                                fieldId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                name: "name",
                                entityId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                value: Optional(JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )),
                                confidence: Optional(1.1),
                                rationale: Optional("rationale"),
                                createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                                createdBy: Optional(ChangeAuthor(
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                ))
                            )
                        ])
                    ),
                    summary: ConversationSummary(
                        actionIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        incompleteActionIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        matchedCharterIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        matchedCharterNames: [
                            "matchedCharterNames",
                            "matchedCharterNames"
                        ],
                        matchedSegmentedCharterNames: [
                            "matchedSegmentedCharterNames",
                            "matchedSegmentedCharterNames"
                        ],
                        insertCount: 1,
                        thumbsUpCount: 1,
                        thumbsDownCount: 1,
                        handoffCount: 1,
                        userMessageCount: 1,
                        botMessageCount: 1,
                        csat: Optional(1.1),
                        handleTime: Optional(1000000),
                        humanAgentResponseDelay: Optional(1000000),
                        humanAgents: [
                            "humanAgents",
                            "humanAgents"
                        ],
                        humanAgentsWithInserts: [
                            "humanAgentsWithInserts",
                            "humanAgentsWithInserts"
                        ],
                        users: [
                            "users",
                            "users"
                        ],
                        userIdentifiers: [
                            "userIdentifiers",
                            "userIdentifiers"
                        ],
                        lastUserMessage: Optional("lastUserMessage"),
                        lastBotMessage: Optional("lastBotMessage"),
                        involvedAppIds: []
                    ),
                    deleted: true,
                    open: true,
                    llmEnabled: true,
                    simulationContext: Optional(SimulationContext(
                        additionalPromptText: Optional("additionalPromptText"),
                        persona: Optional(.casualBuddy),
                        availableKnowledgeBases: Optional([]),
                        variantId: Optional(EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        )),
                        evaluateWithCharters: Optional(true),
                        actionMocks: Optional([
                            SimulationActionMock(
                                actionId: EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                behavior: .fixedResponse(
                                    .init(
                                        effects: Optional(ActionEffects(

                                        )),
                                        response: "response",
                                        data: Optional([:]),
                                        status: Optional(.success),
                                        errorMessage: Optional("errorMessage")
                                    )
                                )
                            ),
                            SimulationActionMock(
                                actionId: EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                behavior: .fixedResponse(
                                    .init(
                                        effects: Optional(ActionEffects(

                                        )),
                                        response: "response",
                                        data: Optional([:]),
                                        status: Optional(.success),
                                        errorMessage: Optional("errorMessage")
                                    )
                                )
                            )
                        ]),
                        defaultActionBehavior: Optional(.fixedResponse(
                            .init(
                                effects: Optional(ActionEffects(
                                    conversationMetadata: Optional([:]),
                                    userData: Optional(UserDataEffect(

                                    ))
                                )),
                                response: "response",
                                data: Optional([
                                    "data": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ]),
                                status: Optional(.success),
                                errorMessage: Optional("errorMessage")
                            )
                        ))
                    )),
                    executionMode: .live,
                    relatedEntities: Optional([
                        .spawnFrom: [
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
                        ]
                    ]),
                    conversationMode: Optional(.voice),
                    variantId: Optional(EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ))
                ),
                ConversationPreview(
                    responseConfig: Optional(ResponseConfig(
                        capabilities: [
                            .markdown,
                            .markdown
                        ],
                        isCopilot: true,
                        responseLength: .short,
                        contextFilter: Optional(.byEntities(
                            .init(
                                entities: []
                            )
                        ))
                    )),
                    subject: Optional("subject"),
                    url: Optional("url"),
                    createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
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
                    tags: Optional([]),
                    metadata: Optional([
                        "metadata": "metadata"
                    ]),
                    allMetadata: [
                        "allMetadata": [
                            "allMetadata": "allMetadata"
                        ]
                    ],
                    conversationId: EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    analysis: ConversationAnalysis(
                        userRequest: Optional("userRequest"),
                        agentResponse: Optional("agentResponse"),
                        resolutionStatus: Optional(.unknown),
                        category: Optional("category"),
                        sentiment: Optional(.positive),
                        quality: Optional(.good),
                        qualityReason: Optional(.missingKnowledge),
                        resolvedByMaven: Optional(true),
                        primaryLanguage: Optional("primaryLanguage"),
                        predictedNps: Optional(1.1),
                        csat: Optional(1.1),
                        intelligentFieldValues: Optional([
                            IntelligentFieldValueResponse(
                                fieldId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                name: "name",
                                entityId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                value: Optional(JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )),
                                confidence: Optional(1.1),
                                rationale: Optional("rationale"),
                                createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                                createdBy: Optional(ChangeAuthor(
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                ))
                            ),
                            IntelligentFieldValueResponse(
                                fieldId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                name: "name",
                                entityId: EntityId(
                                    organizationId: "organizationId",
                                    agentId: "agentId",
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                value: Optional(JSONValue.object(
                                    [
                                        "key": JSONValue.string("value")
                                    ]
                                )),
                                confidence: Optional(1.1),
                                rationale: Optional("rationale"),
                                createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                                createdBy: Optional(ChangeAuthor(
                                    name: Optional("name"),
                                    actingAppId: Optional("actingAppId")
                                ))
                            )
                        ])
                    ),
                    summary: ConversationSummary(
                        actionIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        incompleteActionIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        matchedCharterIds: [
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            ),
                            EntityIdWithoutAgent(
                                type: .agent,
                                appId: "appId",
                                referenceId: "x"
                            )
                        ],
                        matchedCharterNames: [
                            "matchedCharterNames",
                            "matchedCharterNames"
                        ],
                        matchedSegmentedCharterNames: [
                            "matchedSegmentedCharterNames",
                            "matchedSegmentedCharterNames"
                        ],
                        insertCount: 1,
                        thumbsUpCount: 1,
                        thumbsDownCount: 1,
                        handoffCount: 1,
                        userMessageCount: 1,
                        botMessageCount: 1,
                        csat: Optional(1.1),
                        handleTime: Optional(1000000),
                        humanAgentResponseDelay: Optional(1000000),
                        humanAgents: [
                            "humanAgents",
                            "humanAgents"
                        ],
                        humanAgentsWithInserts: [
                            "humanAgentsWithInserts",
                            "humanAgentsWithInserts"
                        ],
                        users: [
                            "users",
                            "users"
                        ],
                        userIdentifiers: [
                            "userIdentifiers",
                            "userIdentifiers"
                        ],
                        lastUserMessage: Optional("lastUserMessage"),
                        lastBotMessage: Optional("lastBotMessage"),
                        involvedAppIds: []
                    ),
                    deleted: true,
                    open: true,
                    llmEnabled: true,
                    simulationContext: Optional(SimulationContext(
                        additionalPromptText: Optional("additionalPromptText"),
                        persona: Optional(.casualBuddy),
                        availableKnowledgeBases: Optional([]),
                        variantId: Optional(EntityIdWithoutAgent(
                            type: .agent,
                            appId: "appId",
                            referenceId: "x"
                        )),
                        evaluateWithCharters: Optional(true),
                        actionMocks: Optional([
                            SimulationActionMock(
                                actionId: EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                behavior: .fixedResponse(
                                    .init(
                                        effects: Optional(ActionEffects(

                                        )),
                                        response: "response",
                                        data: Optional([:]),
                                        status: Optional(.success),
                                        errorMessage: Optional("errorMessage")
                                    )
                                )
                            ),
                            SimulationActionMock(
                                actionId: EntityIdWithoutAgent(
                                    type: .agent,
                                    appId: "appId",
                                    referenceId: "x"
                                ),
                                behavior: .fixedResponse(
                                    .init(
                                        effects: Optional(ActionEffects(

                                        )),
                                        response: "response",
                                        data: Optional([:]),
                                        status: Optional(.success),
                                        errorMessage: Optional("errorMessage")
                                    )
                                )
                            )
                        ]),
                        defaultActionBehavior: Optional(.fixedResponse(
                            .init(
                                effects: Optional(ActionEffects(
                                    conversationMetadata: Optional([:]),
                                    userData: Optional(UserDataEffect(

                                    ))
                                )),
                                response: "response",
                                data: Optional([
                                    "data": JSONValue.object(
                                        [
                                            "key": JSONValue.string("value")
                                        ]
                                    )
                                ]),
                                status: Optional(.success),
                                errorMessage: Optional("errorMessage")
                            )
                        ))
                    )),
                    executionMode: .live,
                    relatedEntities: Optional([
                        .spawnFrom: [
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
                        ]
                    ]),
                    conversationMode: Optional(.voice),
                    variantId: Optional(EntityId(
                        organizationId: "organizationId",
                        agentId: "agentId",
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ))
                )
            ],
            totalElements: Optional(1000000),
            nextCursor: Optional("nextCursor")
        )
        let response = try await client.conversation.searchCursor(
            request: ConversationsCursorSearchRequest(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deliverMessage1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "status": "DELIVERED",
                  "conversationId": {
                    "type": "CONVERSATION",
                    "appId": "chat-app",
                    "referenceId": "conversation-0",
                    "organizationId": "acme",
                    "agentId": "support"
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
        let expectedResponse = DeliverMessageResponse(
            status: .delivered,
            conversationId: Optional(EntityId(
                type: .conversation,
                appId: "chat-app",
                referenceId: "conversation-0",
                organizationId: "acme",
                agentId: "support"
            ))
        )
        let response = try await client.conversation.deliverMessage(
            request: DeliverMessageRequest.conversation(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deliverMessage2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "status": "DELIVERED",
                  "conversationId": {
                    "type": "CONVERSATION",
                    "appId": "chat-app",
                    "referenceId": "conversation-0",
                    "organizationId": "acme",
                    "agentId": "support"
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
        let expectedResponse = DeliverMessageResponse(
            status: .delivered,
            conversationId: Optional(EntityId(
                type: .conversation,
                appId: "chat-app",
                referenceId: "conversation-0",
                organizationId: "acme",
                agentId: "support"
            ))
        )
        let response = try await client.conversation.deliverMessage(
            request: DeliverMessageRequest.conversation(
                .init(
                    content: DeliverContent.ask(
                        .init(
                            conversationMessageId: EntityIdBase(
                                referenceId: "message-1"
                            ),
                            type: .proactive,
                            text: "Tell the user their refund was approved.",
                            userId: EntityIdBase(
                                referenceId: "system-live-support"
                            )
                        )
                    ),
                    conversationId: EntityIdWithoutAgent(
                        type: .conversation,
                        appId: "chat-app",
                        referenceId: "conversation-0"
                    )
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deliverMessage3() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "status": "DELIVERED",
                  "conversationId": {
                    "type": "CONVERSATION",
                    "appId": "chat-app",
                    "referenceId": "conversation-7",
                    "organizationId": "acme",
                    "agentId": "support"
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
        let expectedResponse = DeliverMessageResponse(
            status: .delivered,
            conversationId: Optional(EntityId(
                type: .conversation,
                appId: "chat-app",
                referenceId: "conversation-7",
                organizationId: "acme",
                agentId: "support"
            ))
        )
        let response = try await client.conversation.deliverMessage(
            request: DeliverMessageRequest.user(
                .init(
                    content: DeliverContent.ask(
                        .init(
                            conversationMessageId: EntityIdBase(
                                referenceId: "message-2"
                            ),
                            type: .proactive,
                            text: "Tell the user their order has shipped.",
                            userId: EntityIdBase(
                                referenceId: "system-orders"
                            )
                        )
                    ),
                    userId: EntityIdWithoutAgent(
                        type: .user,
                        appId: "shop-app",
                        referenceId: "customer-42"
                    ),
                    appIds: [
                        "chat-app",
                        "email-app"
                    ]
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}