import Foundation

/// One app's user, as each conversation's user starts: the identifiers and data that app
/// gives the user. A conversation's user is one simulation agent user with an app user per
/// entry, and every scenario result gets a new one.
/// 
/// **Identifiers can merge these users.** A result's user is never merged when it is created,
/// but a simulation user with identifiers can be merged later with any other simulation user
/// on the same agent that shares one of them. That includes the users of every other result
/// of this suite, users of other suites with the same identifier, and simulation users
/// created through the users API. Merges happen when a simulation user is created or updated
/// through the users API with a matching identifier, or when duplicate users are merged. A
/// merged user carries the data of every user merged into it, so results stop being
/// isolated from each other. Live users are never merged with simulation users.
/// 
/// To guarantee each result's user is isolated, leave `identifiers` empty and give the user
/// its details through `data` instead. How simulation users merge will change in a later
/// release.
public struct ScenarioAppUserSetup: Codable, Hashable, Sendable {
    /// Used to determine whether two users from different apps are the same
    public let identifiers: JSONValue
    /// Data about the user, keyed by field name.
    /// 
    /// Do not store credentials, tokens or other secrets here, whatever their `visibility`.
    /// User data is not secret storage: values are stored as given, and the users API returns
    /// them in full to callers that can read users. To pass a per-user credential to your
    /// app's actions, send it as `transientData` on the ask or submit-action-form request, which
    /// is forwarded to the actions of that request and not stored.
    public let data: [String: UserData]
    /// The app this user belongs to.
    public let appId: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        identifiers: JSONValue,
        data: [String: UserData],
        appId: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.identifiers = identifiers
        self.data = data
        self.appId = appId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.identifiers = try container.decode(JSONValue.self, forKey: .identifiers)
        self.data = try container.decode([String: UserData].self, forKey: .data)
        self.appId = try container.decode(String.self, forKey: .appId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.identifiers, forKey: .identifiers)
        try container.encode(self.data, forKey: .data)
        try container.encode(self.appId, forKey: .appId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case identifiers
        case data
        case appId
    }
}