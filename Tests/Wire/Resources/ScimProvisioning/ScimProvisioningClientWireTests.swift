import Foundation
import Testing
import Api

@Suite("ScimProvisioningClient Wire Tests") struct ScimProvisioningClientWireTests {
    @Test func get1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "endpoint": "endpoint",
                  "connection": {
                    "status": "active",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "tokenCreatedAt": "2024-01-15T09:30:00Z",
                    "tokenExpiresAt": "2024-01-15T09:30:00Z",
                    "tokenLastUsedAt": "2024-01-15T09:30:00Z"
                  },
                  "groupRoles": [
                    {
                      "groupName": "groupName",
                      "role": "OWNER"
                    },
                    {
                      "groupName": "groupName",
                      "role": "OWNER"
                    }
                  ],
                  "verifiedDomains": [
                    "verifiedDomains",
                    "verifiedDomains"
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
        let expectedResponse = ScimProvisioning(
            endpoint: "endpoint",
            connection: Optional(ScimConnection(
                status: .active,
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                tokenCreatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                tokenExpiresAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                tokenLastUsedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
            )),
            groupRoles: [
                ScimGroupRole(
                    groupName: "groupName",
                    role: .owner
                ),
                ScimGroupRole(
                    groupName: "groupName",
                    role: .owner
                )
            ],
            verifiedDomains: [
                "verifiedDomains",
                "verifiedDomains"
            ]
        )
        let response = try await client.scimProvisioning.get(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "endpoint": "endpoint",
                  "token": "token"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ScimProvisioningCredentials(
            endpoint: "endpoint",
            token: "token"
        )
        let response = try await client.scimProvisioning.create(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func rotateToken1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "endpoint": "endpoint",
                  "token": "token"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ScimProvisioningCredentials(
            endpoint: "endpoint",
            token: "token"
        )
        let response = try await client.scimProvisioning.rotateToken(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func setGroupRoles1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "groupRoles": [
                    {
                      "groupName": "groupName",
                      "role": "OWNER"
                    },
                    {
                      "groupName": "groupName",
                      "role": "OWNER"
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
        let expectedResponse = ScimGroupRoles(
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
        )
        let response = try await client.scimProvisioning.setGroupRoles(
            request: ScimGroupRoles(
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
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}