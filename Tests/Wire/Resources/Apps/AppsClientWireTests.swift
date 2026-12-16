import Foundation
import Testing
import Api

@Suite("AppsClient Wire Tests") struct AppsClientWireTests {
    @Test func createOrUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "id": "order-lookup",
                  "name": "Order lookup",
                  "developerOrganizationId": "acme",
                  "visibility": "IN_DEVELOPMENT",
                  "shortDescription": "Looks up an order's status.",
                  "categories": [
                    "CUSTOMER_SUPPORT"
                  ],
                  "capabilities": [
                    "ACTIONS"
                  ],
                  "links": [],
                  "settingsSchema": [
                    {
                      "key": "apiKey",
                      "type": "text",
                      "displayName": "API key"
                    }
                  ],
                  "requestedPermissions": [
                    "read:conversations"
                  ],
                  "installCount": 0,
                  "deploymentType": "NONE"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AppResponse(
            id: "order-lookup",
            name: "Order lookup",
            developerOrganizationId: "acme",
            visibility: .inDevelopment,
            shortDescription: Optional("Looks up an order's status."),
            categories: [
                .customerSupport
            ],
            capabilities: [
                .actions
            ],
            links: [],
            settingsSchema: [
                .text(
                    .init(
                        key: "apiKey",
                        displayName: "API key"
                    )
                )
            ],
            requestedPermissions: [
                "read:conversations"
            ],
            installCount: 0,
            deploymentType: .none
        )
        let response = try await client.apps.createOrUpdate(
            request: AppRequest(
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
                  "previewUrl": "previewUrl",
                  "id": "id",
                  "name": "name",
                  "developerOrganizationId": "developerOrganizationId",
                  "visibility": "IN_DEVELOPMENT",
                  "isAgentApp": true,
                  "shortDescription": "shortDescription",
                  "categories": [
                    "COMMUNICATION",
                    "COMMUNICATION"
                  ],
                  "capabilities": [
                    "ACTIONS",
                    "ACTIONS"
                  ],
                  "description": "description",
                  "creator": {
                    "organizationId": "organizationId",
                    "name": "name",
                    "website": "website",
                    "email": "email",
                    "phone": "phone"
                  },
                  "logoUrl": "logoUrl",
                  "installationInstructions": "installationInstructions",
                  "instructions": "instructions",
                  "links": [
                    {
                      "title": "title",
                      "description": "description",
                      "url": "url"
                    },
                    {
                      "title": "title",
                      "description": "description",
                      "url": "url"
                    }
                  ],
                  "settingsSchema": [
                    {
                      "type": "text",
                      "defaultValue": "defaultValue",
                      "validation": {
                        "pattern": "pattern",
                        "errorMessage": "errorMessage"
                      },
                      "validations": [
                        {
                          "pattern": "pattern",
                          "errorMessage": "errorMessage"
                        },
                        {
                          "pattern": "pattern",
                          "errorMessage": "errorMessage"
                        }
                      ],
                      "key": "key",
                      "displayName": "displayName",
                      "description": "description",
                      "visibility": "VISIBLE",
                      "required": true
                    },
                    {
                      "type": "text",
                      "defaultValue": "defaultValue",
                      "validation": {
                        "pattern": "pattern",
                        "errorMessage": "errorMessage"
                      },
                      "validations": [
                        {
                          "pattern": "pattern",
                          "errorMessage": "errorMessage"
                        },
                        {
                          "pattern": "pattern",
                          "errorMessage": "errorMessage"
                        }
                      ],
                      "key": "key",
                      "displayName": "displayName",
                      "description": "description",
                      "visibility": "VISIBLE",
                      "required": true
                    }
                  ],
                  "requestedPermissions": [
                    "requestedPermissions",
                    "requestedPermissions"
                  ],
                  "installCount": 1,
                  "deploymentType": "VERCEL_AND_GITHUB"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = App(
            previewUrl: Optional("previewUrl"),
            id: "id",
            name: "name",
            developerOrganizationId: "developerOrganizationId",
            visibility: .inDevelopment,
            isAgentApp: Optional(true),
            shortDescription: Optional("shortDescription"),
            categories: [
                .communication,
                .communication
            ],
            capabilities: [
                .actions,
                .actions
            ],
            description: Optional("description"),
            creator: Optional(DeveloperOrganization(
                organizationId: "organizationId",
                name: "name",
                website: Optional("website"),
                email: Optional("email"),
                phone: Optional("phone")
            )),
            logoUrl: Optional("logoUrl"),
            installationInstructions: Optional("installationInstructions"),
            instructions: Optional("instructions"),
            links: [
                Link(
                    title: "title",
                    description: Optional("description"),
                    url: "url"
                ),
                Link(
                    title: "title",
                    description: Optional("description"),
                    url: "url"
                )
            ],
            settingsSchema: [
                .text(
                    .init(
                        defaultValue: Optional("defaultValue"),
                        validation: Optional(SettingsSchemaValidation(
                            pattern: "pattern",
                            errorMessage: "errorMessage"
                        )),
                        validations: Optional([
                            SettingsSchemaValidation(
                                pattern: "pattern",
                                errorMessage: "errorMessage"
                            ),
                            SettingsSchemaValidation(
                                pattern: "pattern",
                                errorMessage: "errorMessage"
                            )
                        ]),
                        key: "key",
                        displayName: "displayName",
                        description: Optional("description"),
                        visibility: Optional(.visible),
                        required: Optional(true)
                    )
                ),
                .text(
                    .init(
                        defaultValue: Optional("defaultValue"),
                        validation: Optional(SettingsSchemaValidation(
                            pattern: "pattern",
                            errorMessage: "errorMessage"
                        )),
                        validations: Optional([
                            SettingsSchemaValidation(
                                pattern: "pattern",
                                errorMessage: "errorMessage"
                            ),
                            SettingsSchemaValidation(
                                pattern: "pattern",
                                errorMessage: "errorMessage"
                            )
                        ]),
                        key: "key",
                        displayName: "displayName",
                        description: Optional("description"),
                        visibility: Optional(.visible),
                        required: Optional(true)
                    )
                )
            ],
            requestedPermissions: [
                "requestedPermissions",
                "requestedPermissions"
            ],
            installCount: 1,
            deploymentType: .vercelAndGithub
        )
        let response = try await client.apps.get(
            appId: "appId",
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
                  "previewUrl": "previewUrl",
                  "id": "id",
                  "name": "name",
                  "developerOrganizationId": "developerOrganizationId",
                  "visibility": "IN_DEVELOPMENT",
                  "isAgentApp": true,
                  "shortDescription": "shortDescription",
                  "categories": [
                    "COMMUNICATION",
                    "COMMUNICATION"
                  ],
                  "capabilities": [
                    "ACTIONS",
                    "ACTIONS"
                  ],
                  "description": "description",
                  "creator": {
                    "organizationId": "organizationId",
                    "name": "name",
                    "website": "website",
                    "email": "email",
                    "phone": "phone"
                  },
                  "logoUrl": "logoUrl",
                  "installationInstructions": "installationInstructions",
                  "instructions": "instructions",
                  "links": [
                    {
                      "title": "title",
                      "description": "description",
                      "url": "url"
                    },
                    {
                      "title": "title",
                      "description": "description",
                      "url": "url"
                    }
                  ],
                  "settingsSchema": [
                    {
                      "type": "text",
                      "defaultValue": "defaultValue",
                      "validation": {
                        "pattern": "pattern",
                        "errorMessage": "errorMessage"
                      },
                      "validations": [
                        {
                          "pattern": "pattern",
                          "errorMessage": "errorMessage"
                        },
                        {
                          "pattern": "pattern",
                          "errorMessage": "errorMessage"
                        }
                      ],
                      "key": "key",
                      "displayName": "displayName",
                      "description": "description",
                      "visibility": "VISIBLE",
                      "required": true
                    },
                    {
                      "type": "text",
                      "defaultValue": "defaultValue",
                      "validation": {
                        "pattern": "pattern",
                        "errorMessage": "errorMessage"
                      },
                      "validations": [
                        {
                          "pattern": "pattern",
                          "errorMessage": "errorMessage"
                        },
                        {
                          "pattern": "pattern",
                          "errorMessage": "errorMessage"
                        }
                      ],
                      "key": "key",
                      "displayName": "displayName",
                      "description": "description",
                      "visibility": "VISIBLE",
                      "required": true
                    }
                  ],
                  "requestedPermissions": [
                    "requestedPermissions",
                    "requestedPermissions"
                  ],
                  "installCount": 1,
                  "deploymentType": "VERCEL_AND_GITHUB"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AppResponse(
            previewUrl: Optional("previewUrl"),
            id: "id",
            name: "name",
            developerOrganizationId: "developerOrganizationId",
            visibility: .inDevelopment,
            isAgentApp: Optional(true),
            shortDescription: Optional("shortDescription"),
            categories: [
                .communication,
                .communication
            ],
            capabilities: [
                .actions,
                .actions
            ],
            description: Optional("description"),
            creator: Optional(DeveloperOrganization(
                organizationId: "organizationId",
                name: "name",
                website: Optional("website"),
                email: Optional("email"),
                phone: Optional("phone")
            )),
            logoUrl: Optional("logoUrl"),
            installationInstructions: Optional("installationInstructions"),
            instructions: Optional("instructions"),
            links: [
                Link(
                    title: "title",
                    description: Optional("description"),
                    url: "url"
                ),
                Link(
                    title: "title",
                    description: Optional("description"),
                    url: "url"
                )
            ],
            settingsSchema: [
                .text(
                    .init(
                        defaultValue: Optional("defaultValue"),
                        validation: Optional(SettingsSchemaValidation(
                            pattern: "pattern",
                            errorMessage: "errorMessage"
                        )),
                        validations: Optional([
                            SettingsSchemaValidation(
                                pattern: "pattern",
                                errorMessage: "errorMessage"
                            ),
                            SettingsSchemaValidation(
                                pattern: "pattern",
                                errorMessage: "errorMessage"
                            )
                        ]),
                        key: "key",
                        displayName: "displayName",
                        description: Optional("description"),
                        visibility: Optional(.visible),
                        required: Optional(true)
                    )
                ),
                .text(
                    .init(
                        defaultValue: Optional("defaultValue"),
                        validation: Optional(SettingsSchemaValidation(
                            pattern: "pattern",
                            errorMessage: "errorMessage"
                        )),
                        validations: Optional([
                            SettingsSchemaValidation(
                                pattern: "pattern",
                                errorMessage: "errorMessage"
                            ),
                            SettingsSchemaValidation(
                                pattern: "pattern",
                                errorMessage: "errorMessage"
                            )
                        ]),
                        key: "key",
                        displayName: "displayName",
                        description: Optional("description"),
                        visibility: Optional(.visible),
                        required: Optional(true)
                    )
                )
            ],
            requestedPermissions: [
                "requestedPermissions",
                "requestedPermissions"
            ],
            installCount: 1,
            deploymentType: .vercelAndGithub
        )
        let response = try await client.apps.patch(
            appId: "appId",
            request: AppPatchRequest(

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
                  "apps": [
                    {
                      "id": "id",
                      "name": "name",
                      "developerOrganizationId": "developerOrganizationId",
                      "visibility": "IN_DEVELOPMENT",
                      "isAgentApp": true,
                      "shortDescription": "shortDescription",
                      "categories": [
                        "COMMUNICATION",
                        "COMMUNICATION"
                      ],
                      "capabilities": [
                        "ACTIONS",
                        "ACTIONS"
                      ],
                      "requestedPermissions": [
                        "requestedPermissions",
                        "requestedPermissions"
                      ],
                      "installCount": 1,
                      "deploymentType": "VERCEL_AND_GITHUB"
                    },
                    {
                      "id": "id",
                      "name": "name",
                      "developerOrganizationId": "developerOrganizationId",
                      "visibility": "IN_DEVELOPMENT",
                      "isAgentApp": true,
                      "shortDescription": "shortDescription",
                      "categories": [
                        "COMMUNICATION",
                        "COMMUNICATION"
                      ],
                      "capabilities": [
                        "ACTIONS",
                        "ACTIONS"
                      ],
                      "requestedPermissions": [
                        "requestedPermissions",
                        "requestedPermissions"
                      ],
                      "installCount": 1,
                      "deploymentType": "VERCEL_AND_GITHUB"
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
        let expectedResponse = AppsSearchResponse(
            apps: [
                AppSummary(
                    id: "id",
                    name: "name",
                    developerOrganizationId: "developerOrganizationId",
                    visibility: .inDevelopment,
                    isAgentApp: Optional(true),
                    shortDescription: Optional("shortDescription"),
                    categories: [
                        .communication,
                        .communication
                    ],
                    capabilities: [
                        .actions,
                        .actions
                    ],
                    requestedPermissions: [
                        "requestedPermissions",
                        "requestedPermissions"
                    ],
                    installCount: 1,
                    deploymentType: .vercelAndGithub
                ),
                AppSummary(
                    id: "id",
                    name: "name",
                    developerOrganizationId: "developerOrganizationId",
                    visibility: .inDevelopment,
                    isAgentApp: Optional(true),
                    shortDescription: Optional("shortDescription"),
                    categories: [
                        .communication,
                        .communication
                    ],
                    capabilities: [
                        .actions,
                        .actions
                    ],
                    requestedPermissions: [
                        "requestedPermissions",
                        "requestedPermissions"
                    ],
                    installCount: 1,
                    deploymentType: .vercelAndGithub
                )
            ],
            number: 1,
            size: 1,
            totalElements: 1000000,
            totalPages: 1
        )
        let response = try await client.apps.search(
            request: AppsSearchRequest(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getLogoUploadUrl1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "uploadUrl": "https://storage.example.com/apps/order-lookup/logo?signature=upload",
                  "logoUrl": "https://storage.example.com/apps/order-lookup/logo?signature=read"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AppLogoUploadUrlResponse(
            uploadUrl: "https://storage.example.com/apps/order-lookup/logo?signature=upload",
            logoUrl: "https://storage.example.com/apps/order-lookup/logo?signature=read"
        )
        let response = try await client.apps.getLogoUploadUrl(
            appId: "order-lookup",
            request: .init(
                contentType: "image/png",
                contentLength: 20480
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}