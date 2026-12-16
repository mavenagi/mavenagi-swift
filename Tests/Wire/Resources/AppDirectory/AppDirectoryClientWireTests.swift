import Foundation
import Testing
import Api

@Suite("AppDirectoryClient Wire Tests") struct AppDirectoryClientWireTests {
    @Test func search1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "apps": [
                    {
                      "description": "description",
                      "installed": "INSTALLED",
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
                      "creator": {
                        "organizationId": "organizationId",
                        "name": "name",
                        "website": "website",
                        "email": "email",
                        "phone": "phone"
                      },
                      "logoUrl": "logoUrl"
                    },
                    {
                      "description": "description",
                      "installed": "INSTALLED",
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
                      "creator": {
                        "organizationId": "organizationId",
                        "name": "name",
                        "website": "website",
                        "email": "email",
                        "phone": "phone"
                      },
                      "logoUrl": "logoUrl"
                    }
                  ],
                  "allAppsCountByFilter": {
                    "countByVisibility": {
                      "IN_DEVELOPMENT": 1
                    },
                    "countByCategory": {
                      "COMMUNICATION": 1
                    }
                  },
                  "installedAppsCountByFilter": {
                    "countByVisibility": {
                      "IN_DEVELOPMENT": 1
                    },
                    "countByCategory": {
                      "COMMUNICATION": 1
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
        let expectedResponse = AppsResponse(
            apps: [
                MarketplaceApp(
                    description: Optional("description"),
                    installed: .installed,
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
                    creator: Optional(DeveloperOrganization(
                        organizationId: "organizationId",
                        name: "name",
                        website: Optional("website"),
                        email: Optional("email"),
                        phone: Optional("phone")
                    )),
                    logoUrl: Optional("logoUrl")
                ),
                MarketplaceApp(
                    description: Optional("description"),
                    installed: .installed,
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
                    creator: Optional(DeveloperOrganization(
                        organizationId: "organizationId",
                        name: "name",
                        website: Optional("website"),
                        email: Optional("email"),
                        phone: Optional("phone")
                    )),
                    logoUrl: Optional("logoUrl")
                )
            ],
            allAppsCountByFilter: Optional(CountByFilterResult(
                countByVisibility: [
                    .inDevelopment: 1
                ],
                countByCategory: [
                    .communication: 1
                ]
            )),
            installedAppsCountByFilter: Optional(CountByFilterResult(
                countByVisibility: [
                    .inDevelopment: 1
                ],
                countByCategory: [
                    .communication: 1
                ]
            )),
            number: 1,
            size: 1,
            totalElements: 1000000,
            totalPages: 1
        )
        let response = try await client.appDirectory.search(
            request: DirectoryAppsSearchRequest(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func searchFunctions1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "functions": [
                    {
                      "functionId": {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "functionType": "ACTION",
                      "installed": "INSTALLED",
                      "publishedVersionId": {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      }
                    },
                    {
                      "functionId": {
                        "type": "AGENT",
                        "appId": "appId",
                        "referenceId": "x"
                      },
                      "functionType": "ACTION",
                      "installed": "INSTALLED",
                      "publishedVersionId": {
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
        let expectedResponse = DirectoryFunctionsSearchResponse(
            functions: [
                DirectoryFunctionSummary(
                    functionId: EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    functionType: Optional(.action),
                    installed: .installed,
                    publishedVersionId: EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                ),
                DirectoryFunctionSummary(
                    functionId: EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    ),
                    functionType: Optional(.action),
                    installed: .installed,
                    publishedVersionId: EntityIdWithoutAgent(
                        type: .agent,
                        appId: "appId",
                        referenceId: "x"
                    )
                )
            ],
            number: 1,
            size: 1,
            totalElements: 1000000,
            totalPages: 1
        )
        let response = try await client.appDirectory.searchFunctions(
            request: DirectoryFunctionsSearchRequest(

            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getFunction1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "version": {
                    "code": "code",
                    "versionId": {
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "functionId": {
                      "type": "AGENT",
                      "appId": "appId",
                      "referenceId": "x"
                    },
                    "parameters": {
                      "parameters": "STRING"
                    },
                    "createdAt": "2024-01-15T09:30:00Z",
                    "releasedAt": "2024-01-15T09:30:00Z",
                    "published": true
                  },
                  "functionId": {
                    "type": "AGENT",
                    "appId": "appId",
                    "referenceId": "x"
                  },
                  "functionType": "ACTION",
                  "installed": "INSTALLED",
                  "publishedVersionId": {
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
        let expectedResponse = DirectoryFunction(
            version: FunctionVersionResponse(
                code: "code",
                versionId: EntityIdWithoutAgent(
                    type: .agent,
                    appId: "appId",
                    referenceId: "x"
                ),
                functionId: EntityIdWithoutAgent(
                    type: .agent,
                    appId: "appId",
                    referenceId: "x"
                ),
                parameters: [
                    "parameters": .string
                ],
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                releasedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                published: true
            ),
            functionId: EntityIdWithoutAgent(
                type: .agent,
                appId: "appId",
                referenceId: "x"
            ),
            functionType: Optional(.action),
            installed: .installed,
            publishedVersionId: EntityIdWithoutAgent(
                type: .agent,
                appId: "appId",
                referenceId: "x"
            )
        )
        let response = try await client.appDirectory.getFunction(
            appId: "appId",
            functionReferenceId: "functionReferenceId",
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
                  "installed": "INSTALLED",
                  "settings": {
                    "key": "value"
                  },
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
        let expectedResponse = MarketplaceAppDetail(
            installed: .installed,
            settings: Optional(JSONValue.object(
                [
                    "key": JSONValue.string("value")
                ]
            )),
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
            ]
        )
        let response = try await client.appDirectory.get(
            appId: "appId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func install1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "installed": "INSTALLED",
                  "settings": {
                    "key": "value"
                  },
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
        let expectedResponse = MarketplaceAppDetail(
            installed: .installed,
            settings: Optional(JSONValue.object(
                [
                    "key": JSONValue.string("value")
                ]
            )),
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
            ]
        )
        let response = try await client.appDirectory.install(
            appId: "appId",
            request: InstallDirectoryAppRequest(
                settings: .object([
                    "key": .string("value")
                ])
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getSettingDownloadUrl1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "downloadUrl": "downloadUrl"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetDirectoryAppSettingDownloadUrlResponse(
            downloadUrl: "downloadUrl"
        )
        let response = try await client.appDirectory.getSettingDownloadUrl(
            appId: "appId",
            settingsKey: "settingsKey",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getSettingUploadUrl1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "uploadUrl": "uploadUrl",
                  "downloadUrl": "downloadUrl"
                }
                """.utf8
            )
        )
        let client = MavenAGI(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetDirectoryAppSettingUploadUrlResponse(
            uploadUrl: "uploadUrl",
            downloadUrl: "downloadUrl"
        )
        let response = try await client.appDirectory.getSettingUploadUrl(
            appId: "appId",
            settingsKey: "settingsKey",
            request: .init(
                contentLength: 1,
                contentType: "contentType"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}