import Foundation

/// What your app can show in Magi's answers.
public struct AskMagiResponseConfig: Codable, Hashable, Sendable {
    /// The capabilities your app supports. Send only `MARKDOWN`, `FORMS` and `CHARTS_HIGHCHARTS_TS`.
    /// Any other capability gets a 400.
    /// 
    /// - `MARKDOWN`: Magi formats its answers in Markdown. Without it, the answers are plain text.
    /// - `FORMS`: Magi can answer with an action form. Show the form, and send what the person fills in
    ///   as `actionFormSubmission`. Without it, Magi does not use actions that need a form.
    /// - `CHARTS_HIGHCHARTS_TS`: Magi can answer with a Highcharts chart.
    public let capabilities: [Capability]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        capabilities: [Capability],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.capabilities = capabilities
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.capabilities = try container.decode([Capability].self, forKey: .capabilities)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.capabilities, forKey: .capabilities)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case capabilities
    }
}