import Foundation
import Testing
import Api

@Suite("FunctionsClient Wire Tests") struct FunctionsClientWireTests {
    @Test func createOrUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "functionId": {
                    "referenceId": "get-balance",
                    "type": "FUNCTION",
                    "appId": "my-billing-system"
                  },
                  "functionType": "ACTION",
                  "status": "ACTIVE",
                  "publishedVersionId": {
                    "referenceId": "functionversion_k3x9q2m7p1v8w4z6",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "latestVersionId": {
                    "referenceId": "functionversion_r5t2y8u1i4o7p3a9",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "createdAt": "2026-09-01T12:00:00Z",
                  "updatedAt": "2026-09-15T12:00:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = FunctionResponse(
            functionId: EntityIdWithoutAgent(
                referenceId: "get-balance",
                type: .function,
                appId: "my-billing-system"
            ),
            functionType: Optional(.action),
            status: .active,
            publishedVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                referenceId: "functionversion_k3x9q2m7p1v8w4z6",
                type: .functionVersion,
                appId: "my-billing-system"
            )),
            latestVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                referenceId: "functionversion_r5t2y8u1i4o7p3a9",
                type: .functionVersion,
                appId: "my-billing-system"
            )),
            createdAt: try! Date("2026-09-01T12:00:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-09-15T12:00:00Z", strategy: .iso8601)
        )
        let response = try await client.functions.createOrUpdate(
            request: FunctionRequest(
                functionId: EntityIdWithoutAgent(
                    type: .function,
                    appId: "my-billing-system",
                    referenceId: "get-balance"
                ),
                functionType: .action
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
                  "functionId": {
                    "referenceId": "get-balance",
                    "type": "FUNCTION",
                    "appId": "my-billing-system"
                  },
                  "functionType": "ACTION",
                  "status": "ACTIVE",
                  "publishedVersionId": {
                    "referenceId": "functionversion_k3x9q2m7p1v8w4z6",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "latestVersionId": {
                    "referenceId": "functionversion_r5t2y8u1i4o7p3a9",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "createdAt": "2026-09-01T12:00:00Z",
                  "updatedAt": "2026-09-15T12:00:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = FunctionResponse(
            functionId: EntityIdWithoutAgent(
                referenceId: "get-balance",
                type: .function,
                appId: "my-billing-system"
            ),
            functionType: Optional(.action),
            status: .active,
            publishedVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                referenceId: "functionversion_k3x9q2m7p1v8w4z6",
                type: .functionVersion,
                appId: "my-billing-system"
            )),
            latestVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                referenceId: "functionversion_r5t2y8u1i4o7p3a9",
                type: .functionVersion,
                appId: "my-billing-system"
            )),
            createdAt: try! Date("2026-09-01T12:00:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-09-15T12:00:00Z", strategy: .iso8601)
        )
        let response = try await client.functions.get(
            functionReferenceId: "get-balance",
            appId: "my-billing-system",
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
                  "functionId": {
                    "referenceId": "get-balance",
                    "type": "FUNCTION",
                    "appId": "my-billing-system"
                  },
                  "functionType": "ACTION",
                  "status": "ACTIVE",
                  "publishedVersionId": {
                    "referenceId": "functionversion_k3x9q2m7p1v8w4z6",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "latestVersionId": {
                    "referenceId": "functionversion_r5t2y8u1i4o7p3a9",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "createdAt": "2026-09-01T12:00:00Z",
                  "updatedAt": "2026-09-15T12:00:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = FunctionResponse(
            functionId: EntityIdWithoutAgent(
                referenceId: "get-balance",
                type: .function,
                appId: "my-billing-system"
            ),
            functionType: Optional(.action),
            status: .active,
            publishedVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                referenceId: "functionversion_k3x9q2m7p1v8w4z6",
                type: .functionVersion,
                appId: "my-billing-system"
            )),
            latestVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                referenceId: "functionversion_r5t2y8u1i4o7p3a9",
                type: .functionVersion,
                appId: "my-billing-system"
            )),
            createdAt: try! Date("2026-09-01T12:00:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-09-15T12:00:00Z", strategy: .iso8601)
        )
        let response = try await client.functions.patch(
            functionReferenceId: "get-balance",
            appId: "my-billing-system",
            request: .init(status: .active),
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
                  "functionId": {
                    "referenceId": "get-balance",
                    "type": "FUNCTION",
                    "appId": "my-billing-system"
                  },
                  "functionType": "ACTION",
                  "status": "ACTIVE",
                  "publishedVersionId": {
                    "referenceId": "functionversion_k3x9q2m7p1v8w4z6",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "latestVersionId": {
                    "referenceId": "functionversion_r5t2y8u1i4o7p3a9",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "createdAt": "2026-09-01T12:00:00Z",
                  "updatedAt": "2026-09-15T12:00:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = FunctionResponse(
            functionId: EntityIdWithoutAgent(
                referenceId: "get-balance",
                type: .function,
                appId: "my-billing-system"
            ),
            functionType: Optional(.action),
            status: .active,
            publishedVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                referenceId: "functionversion_k3x9q2m7p1v8w4z6",
                type: .functionVersion,
                appId: "my-billing-system"
            )),
            latestVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                referenceId: "functionversion_r5t2y8u1i4o7p3a9",
                type: .functionVersion,
                appId: "my-billing-system"
            )),
            createdAt: try! Date("2026-09-01T12:00:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-09-15T12:00:00Z", strategy: .iso8601)
        )
        let response = try await client.functions.delete(
            functionReferenceId: "get-balance",
            appId: "my-billing-system",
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
                  "functions": [
                    {
                      "functionId": {
                        "referenceId": "get-balance",
                        "type": "FUNCTION",
                        "appId": "my-billing-system"
                      },
                      "functionType": "ACTION",
                      "status": "ACTIVE",
                      "publishedVersionId": {
                        "referenceId": "functionversion_k3x9q2m7p1v8w4z6",
                        "type": "FUNCTION_VERSION",
                        "appId": "my-billing-system"
                      },
                      "latestVersionId": {
                        "referenceId": "functionversion_r5t2y8u1i4o7p3a9",
                        "type": "FUNCTION_VERSION",
                        "appId": "my-billing-system"
                      },
                      "createdAt": "2026-09-01T12:00:00Z",
                      "updatedAt": "2026-09-15T12:00:00Z"
                    }
                  ],
                  "number": 0,
                  "size": 20,
                  "totalElements": 1,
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
        let expectedResponse = FunctionsSearchResponse(
            functions: [
                FunctionResponse(
                    functionId: EntityIdWithoutAgent(
                        referenceId: "get-balance",
                        type: .function,
                        appId: "my-billing-system"
                    ),
                    functionType: Optional(.action),
                    status: .active,
                    publishedVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                        referenceId: "functionversion_k3x9q2m7p1v8w4z6",
                        type: .functionVersion,
                        appId: "my-billing-system"
                    )),
                    latestVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                        referenceId: "functionversion_r5t2y8u1i4o7p3a9",
                        type: .functionVersion,
                        appId: "my-billing-system"
                    )),
                    createdAt: try! Date("2026-09-01T12:00:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2026-09-15T12:00:00Z", strategy: .iso8601)
                )
            ],
            number: 0,
            size: 20,
            totalElements: 1,
            totalPages: 1
        )
        let response = try await client.functions.search(
            request: FunctionsSearchRequest(
                appId: "my-billing-system"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createVersion1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "versionId": {
                    "referenceId": "functionversion_k3x9q2m7p1v8w4z6",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "functionId": {
                    "referenceId": "get-balance",
                    "type": "FUNCTION",
                    "appId": "my-billing-system"
                  },
                  "code": "export default async ({params}) => ({balance: 42, accountId: params.accountId})",
                  "parameters": {
                    "accountId": "STRING"
                  },
                  "createdAt": "2026-09-15T12:00:00Z",
                  "releasedAt": "2026-09-15T12:00:00Z",
                  "published": true
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = FunctionVersionResponse(
            versionId: EntityIdWithoutAgent(
                referenceId: "functionversion_k3x9q2m7p1v8w4z6",
                type: .functionVersion,
                appId: "my-billing-system"
            ),
            functionId: EntityIdWithoutAgent(
                referenceId: "get-balance",
                type: .function,
                appId: "my-billing-system"
            ),
            code: "export default async ({params}) => ({balance: 42, accountId: params.accountId})",
            parameters: [
                "accountId": .string
            ],
            createdAt: try! Date("2026-09-15T12:00:00Z", strategy: .iso8601),
            releasedAt: Optional(try! Date("2026-09-15T12:00:00Z", strategy: .iso8601)),
            published: true
        )
        let response = try await client.functions.createVersion(
            functionReferenceId: "get-balance",
            request: .init(
                appId: "my-billing-system",
                code: "export default async ({params}) => ({balance: 42, accountId: params.accountId})",
                parameters: [
                    "accountId": .string
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getVersion1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "versionId": {
                    "referenceId": "functionversion_k3x9q2m7p1v8w4z6",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "functionId": {
                    "referenceId": "get-balance",
                    "type": "FUNCTION",
                    "appId": "my-billing-system"
                  },
                  "code": "export default async ({params}) => ({balance: 42, accountId: params.accountId})",
                  "parameters": {
                    "accountId": "STRING"
                  },
                  "createdAt": "2026-09-15T12:00:00Z",
                  "releasedAt": "2026-09-15T12:00:00Z",
                  "published": true
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = FunctionVersionResponse(
            versionId: EntityIdWithoutAgent(
                referenceId: "functionversion_k3x9q2m7p1v8w4z6",
                type: .functionVersion,
                appId: "my-billing-system"
            ),
            functionId: EntityIdWithoutAgent(
                referenceId: "get-balance",
                type: .function,
                appId: "my-billing-system"
            ),
            code: "export default async ({params}) => ({balance: 42, accountId: params.accountId})",
            parameters: [
                "accountId": .string
            ],
            createdAt: try! Date("2026-09-15T12:00:00Z", strategy: .iso8601),
            releasedAt: Optional(try! Date("2026-09-15T12:00:00Z", strategy: .iso8601)),
            published: true
        )
        let response = try await client.functions.getVersion(
            functionReferenceId: "get-balance",
            versionReferenceId: "functionversion_k3x9q2m7p1v8w4z6",
            appId: "my-billing-system",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func searchVersions1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "versions": [
                    {
                      "versionId": {
                        "referenceId": "functionversion_k3x9q2m7p1v8w4z6",
                        "type": "FUNCTION_VERSION",
                        "appId": "my-billing-system"
                      },
                      "functionId": {
                        "referenceId": "get-balance",
                        "type": "FUNCTION",
                        "appId": "my-billing-system"
                      },
                      "parameters": {
                        "accountId": "STRING"
                      },
                      "createdAt": "2026-09-15T12:00:00Z",
                      "releasedAt": "2026-09-15T12:00:00Z",
                      "published": true
                    }
                  ],
                  "number": 0,
                  "size": 20,
                  "totalElements": 1,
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
        let expectedResponse = FunctionVersionsSearchResponse(
            versions: [
                FunctionVersionSummary(
                    versionId: EntityIdWithoutAgent(
                        referenceId: "functionversion_k3x9q2m7p1v8w4z6",
                        type: .functionVersion,
                        appId: "my-billing-system"
                    ),
                    functionId: EntityIdWithoutAgent(
                        referenceId: "get-balance",
                        type: .function,
                        appId: "my-billing-system"
                    ),
                    parameters: [
                        "accountId": .string
                    ],
                    createdAt: try! Date("2026-09-15T12:00:00Z", strategy: .iso8601),
                    releasedAt: Optional(try! Date("2026-09-15T12:00:00Z", strategy: .iso8601)),
                    published: true
                )
            ],
            number: 0,
            size: 20,
            totalElements: 1,
            totalPages: 1
        )
        let response = try await client.functions.searchVersions(
            functionReferenceId: "get-balance",
            request: FunctionVersionsSearchRequest(
                appId: "my-billing-system"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func publish1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "functionId": {
                    "referenceId": "get-balance",
                    "type": "FUNCTION",
                    "appId": "my-billing-system"
                  },
                  "functionType": "ACTION",
                  "status": "ACTIVE",
                  "publishedVersionId": {
                    "referenceId": "functionversion_k3x9q2m7p1v8w4z6",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "latestVersionId": {
                    "referenceId": "functionversion_r5t2y8u1i4o7p3a9",
                    "type": "FUNCTION_VERSION",
                    "appId": "my-billing-system"
                  },
                  "createdAt": "2026-09-01T12:00:00Z",
                  "updatedAt": "2026-09-15T12:00:00Z"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = FunctionResponse(
            functionId: EntityIdWithoutAgent(
                referenceId: "get-balance",
                type: .function,
                appId: "my-billing-system"
            ),
            functionType: Optional(.action),
            status: .active,
            publishedVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                referenceId: "functionversion_k3x9q2m7p1v8w4z6",
                type: .functionVersion,
                appId: "my-billing-system"
            )),
            latestVersionId: Nullable<EntityIdWithoutAgent>.value(EntityIdWithoutAgent(
                referenceId: "functionversion_r5t2y8u1i4o7p3a9",
                type: .functionVersion,
                appId: "my-billing-system"
            )),
            createdAt: try! Date("2026-09-01T12:00:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-09-15T12:00:00Z", strategy: .iso8601)
        )
        let response = try await client.functions.publish(
            functionReferenceId: "get-balance",
            request: PublishFunctionRequest(
                appId: "my-billing-system",
                versionId: EntityIdWithoutAgent(
                    type: .functionVersion,
                    appId: "my-billing-system",
                    referenceId: "functionversion_k3x9q2m7p1v8w4z6"
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func execute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "status": "SUCCESS",
                  "data": {
                    "balance": 42,
                    "accountId": "acct_123"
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
        let expectedResponse = ExecuteFunctionResponse(
            status: .success,
            data: Optional(JSONValue.object(
                [
                    "balance": JSONValue.number(42), 
                    "accountId": JSONValue.string("acct_123")
                ]
            ))
        )
        let response = try await client.functions.execute(
            functionReferenceId: "get-balance",
            request: ExecuteFunctionRequest(
                appId: "my-billing-system",
                parameters: [
                    "accountId": .string("acct_123")
                ],
                context: [
                    "conversationId": .string("conversation_123")
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}