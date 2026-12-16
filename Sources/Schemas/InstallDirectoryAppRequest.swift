import Foundation

public struct InstallDirectoryAppRequest: Codable, Hashable, Sendable {
    /// The app's configuration, as an object keyed by setting key.
    /// 
    /// The keys and accepted values are defined by the app itself: fetch the app with
    /// `get` and read its `settingsSchema`, where every entry carries a `key`, a `type`, and
    /// whether it is `required`. Values are merged into the installation's existing settings:
    /// keys you omit keep their stored value. The server does not currently reject an unknown key.
    /// 
    /// After the merge, the settings must satisfy the schema, or the request fails with a 400 and
    /// nothing is saved. The error lists every problem as `<path>: <message>` (for example
    /// `Invalid settings: apiKey: required; auth.region: Must be us or eu`), with each entry
    /// named by its path (`apiKey`, `auth.region`, `rules[0].team`), so one corrected request
    /// can fix them all. The checks are:
    /// 
    /// - Every entry marked `required` has a value. `null`, `""` and `[]` count as missing. An
    ///   entry you leave out that has a `defaultValue` counts as set, but sending it empty does
    ///   not. `oauth` and `image` entries are never required here, because they are set up
    ///   apart from this request.
    /// - Every value matches each of its entry's `validations` patterns. The message is the
    ///   pattern's `errorMessage`. For an `array`, each item is checked. Patterns run with RE2
    ///   syntax, so one that uses a lookaround or a backreference is not checked here.
    /// - A `jsonSchema` entry's value is valid against the entry's `jsonSchema`. A schema that
    ///   uses `pattern` or `patternProperties` anywhere is not checked here.
    /// - A `oneOf` value's `type` names one of the entry's options. The message lists them.
    /// 
    /// Inside a `oneOf`, only the fields of the option its `type` selects are checked, and inside
    /// a `complexarray` each item's fields are. Sending an empty object installs an app with no
    /// required settings.
    /// 
    /// `get` returns each secret entry as a secret reference (a new one on every read), not the
    /// secret. Sending a reference back unchanged here keeps the stored secret, so a settings
    /// object can be read, edited and written back whole. See `MarketplaceAppDetail.settings` for
    /// what each entry returns.
    /// 
    /// The value's JSON type follows the entry's `type`:
    /// 
    /// | Entry type | Value |
    /// | --- | --- |
    /// | `text`, `multiline`, `color`, `dropdown` | string |
    /// | `number` | number |
    /// | `checkbox`, `switch` | boolean |
    /// | `array` | list of strings |
    /// | `complexarray` | list of objects |
    /// | `oneOf`, `jsonSchema` | object matching the entry's schema |
    /// | `section` | object keyed by the section's field keys |
    /// | `oauth`, `image` | omitted (see below) |
    /// 
    /// `image` entries are file settings. Do not send their bytes here: upload them first with
    /// `getSettingUploadUrl` using the same setting key, and the stored file is picked up
    /// automatically. To remove an image, send an empty string for its key. A URL string sent for
    /// an `image` key is stored, but the next read replaces it with a link to a file that was never
    /// uploaded, so the image appears broken. A person connects `oauth` entries after install.
    /// 
    /// ```json
    /// {
    ///   "settings": {
    ///     "acme.api.key": "sk-live-...",
    ///     "acme.region": "us-east-1",
    ///     "acme.sync.enabled": true,
    ///     "acme.retry.count": 3
    ///   }
    /// }
    /// ```
    public let settings: JSONValue
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        settings: JSONValue,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.settings = settings
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.settings = try container.decode(JSONValue.self, forKey: .settings)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.settings, forKey: .settings)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case settings
    }
}