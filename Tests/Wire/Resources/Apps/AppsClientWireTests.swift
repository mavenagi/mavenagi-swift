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
                  "installCount": 0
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
            installCount: 0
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
                  "requestedPermissions": [
                    "requestedPermissions",
                    "requestedPermissions"
                  ],
                  "installCount": 1,
                  "previewUrl": "previewUrl",
                  "id": "id",
                  "name": "name",
                  "developerOrganizationId": "developerOrganizationId",
                  "creator": {
                    "organizationId": "organizationId",
                    "name": "name",
                    "website": "website",
                    "email": "email",
                    "phone": "phone"
                  },
                  "visibility": "IN_DEVELOPMENT",
                  "logoUrl": "logoUrl",
                  "isAgentApp": true,
                  "description": "description",
                  "shortDescription": "shortDescription",
                  "categories": [
                    "COMMUNICATION",
                    "COMMUNICATION"
                  ],
                  "capabilities": [
                    "ACTIONS",
                    "ACTIONS"
                  ],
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
        let expectedResponse = App(
            requestedPermissions: [
                "requestedPermissions",
                "requestedPermissions"
            ],
            installCount: 1,
            previewUrl: Optional("previewUrl"),
            id: "id",
            name: "name",
            developerOrganizationId: "developerOrganizationId",
            creator: Optional(DeveloperOrganization(
                organizationId: "organizationId",
                name: "name",
                website: Optional("website"),
                email: Optional("email"),
                phone: Optional("phone")
            )),
            visibility: .inDevelopment,
            logoUrl: Optional("logoUrl"),
            isAgentApp: Optional(true),
            description: Optional("description"),
            shortDescription: Optional("shortDescription"),
            categories: [
                .communication,
                .communication
            ],
            capabilities: [
                .actions,
                .actions
            ],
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
                  "requestedPermissions": [
                    "requestedPermissions",
                    "requestedPermissions"
                  ],
                  "installCount": 1,
                  "previewUrl": "previewUrl",
                  "id": "id",
                  "name": "name",
                  "developerOrganizationId": "developerOrganizationId",
                  "creator": {
                    "organizationId": "organizationId",
                    "name": "name",
                    "website": "website",
                    "email": "email",
                    "phone": "phone"
                  },
                  "visibility": "IN_DEVELOPMENT",
                  "logoUrl": "logoUrl",
                  "isAgentApp": true,
                  "description": "description",
                  "shortDescription": "shortDescription",
                  "categories": [
                    "COMMUNICATION",
                    "COMMUNICATION"
                  ],
                  "capabilities": [
                    "ACTIONS",
                    "ACTIONS"
                  ],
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
        let expectedResponse = AppResponse(
            requestedPermissions: [
                "requestedPermissions",
                "requestedPermissions"
            ],
            installCount: 1,
            previewUrl: Optional("previewUrl"),
            id: "id",
            name: "name",
            developerOrganizationId: "developerOrganizationId",
            creator: Optional(DeveloperOrganization(
                organizationId: "organizationId",
                name: "name",
                website: Optional("website"),
                email: Optional("email"),
                phone: Optional("phone")
            )),
            visibility: .inDevelopment,
            logoUrl: Optional("logoUrl"),
            isAgentApp: Optional(true),
            description: Optional("description"),
            shortDescription: Optional("shortDescription"),
            categories: [
                .communication,
                .communication
            ],
            capabilities: [
                .actions,
                .actions
            ],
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
                      "requestedPermissions": [
                        "requestedPermissions",
                        "requestedPermissions"
                      ],
                      "installCount": 1,
                      "previewUrl": "previewUrl",
                      "id": "id",
                      "name": "name",
                      "developerOrganizationId": "developerOrganizationId",
                      "creator": {
                        "organizationId": "organizationId",
                        "name": "name",
                        "website": "website",
                        "email": "email",
                        "phone": "phone"
                      },
                      "visibility": "IN_DEVELOPMENT",
                      "logoUrl": "logoUrl",
                      "isAgentApp": true,
                      "description": "description",
                      "shortDescription": "shortDescription",
                      "categories": [
                        "COMMUNICATION",
                        "COMMUNICATION"
                      ],
                      "capabilities": [
                        "ACTIONS",
                        "ACTIONS"
                      ],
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
                    },
                    {
                      "requestedPermissions": [
                        "requestedPermissions",
                        "requestedPermissions"
                      ],
                      "installCount": 1,
                      "previewUrl": "previewUrl",
                      "id": "id",
                      "name": "name",
                      "developerOrganizationId": "developerOrganizationId",
                      "creator": {
                        "organizationId": "organizationId",
                        "name": "name",
                        "website": "website",
                        "email": "email",
                        "phone": "phone"
                      },
                      "visibility": "IN_DEVELOPMENT",
                      "logoUrl": "logoUrl",
                      "isAgentApp": true,
                      "description": "description",
                      "shortDescription": "shortDescription",
                      "categories": [
                        "COMMUNICATION",
                        "COMMUNICATION"
                      ],
                      "capabilities": [
                        "ACTIONS",
                        "ACTIONS"
                      ],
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
                AppResponse(
                    requestedPermissions: [
                        "requestedPermissions",
                        "requestedPermissions"
                    ],
                    installCount: 1,
                    previewUrl: Optional("previewUrl"),
                    id: "id",
                    name: "name",
                    developerOrganizationId: "developerOrganizationId",
                    creator: Optional(DeveloperOrganization(
                        organizationId: "organizationId",
                        name: "name",
                        website: Optional("website"),
                        email: Optional("email"),
                        phone: Optional("phone")
                    )),
                    visibility: .inDevelopment,
                    logoUrl: Optional("logoUrl"),
                    isAgentApp: Optional(true),
                    description: Optional("description"),
                    shortDescription: Optional("shortDescription"),
                    categories: [
                        .communication,
                        .communication
                    ],
                    capabilities: [
                        .actions,
                        .actions
                    ],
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
                ),
                AppResponse(
                    requestedPermissions: [
                        "requestedPermissions",
                        "requestedPermissions"
                    ],
                    installCount: 1,
                    previewUrl: Optional("previewUrl"),
                    id: "id",
                    name: "name",
                    developerOrganizationId: "developerOrganizationId",
                    creator: Optional(DeveloperOrganization(
                        organizationId: "organizationId",
                        name: "name",
                        website: Optional("website"),
                        email: Optional("email"),
                        phone: Optional("phone")
                    )),
                    visibility: .inDevelopment,
                    logoUrl: Optional("logoUrl"),
                    isAgentApp: Optional(true),
                    description: Optional("description"),
                    shortDescription: Optional("shortDescription"),
                    categories: [
                        .communication,
                        .communication
                    ],
                    capabilities: [
                        .actions,
                        .actions
                    ],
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
}