import Foundation

/// The content of an intelligent field -- what it is called, and what the LLM should produce for it.
public struct IntelligentFieldCore: Codable, Hashable, Sendable {
    /// The type of value this field holds. It constrains the schema the LLM is asked to fill
    /// and the JSON type of the computed `value`.
    /// 
    /// - STRING / MULTILINE: a single string
    /// - MULTI_SELECT: a list of strings
    /// - BOOLEAN: `true` or `false`
    /// - NUMBER: a number
    /// 
    /// For a single select, use STRING or NUMBER together with `enumOptions`.
    /// 
    /// Shown in Agent Designer as "Value format" or "Field type".
    public let validationType: IntelligentFieldType
    /// Definition used by the LLM when generating this field's value. Shown in Agent Designer as "Define this field" (the evaluation instructions).
    public let definition: String
    /// The finite set of values this field may take. Omit to let the LLM produce any value of
    /// the `validationType`. Options may be added or removed later with the patch endpoint, as long
    /// as at least one remains. Option values must be unique. When this request updates an existing
    /// field, an option it keeps must keep its `label`; changing it is rejected. With `variantId`,
    /// the existing field is the one that variant has published; an option staged since then may
    /// still change its label. A field recreated after deletion may use any labels.
    /// 
    /// Shown in Agent Designer as "Select Options".
    public let enumOptions: [EnumOption]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        validationType: IntelligentFieldType,
        definition: String,
        enumOptions: [EnumOption]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.validationType = validationType
        self.definition = definition
        self.enumOptions = enumOptions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.validationType = try container.decode(IntelligentFieldType.self, forKey: .validationType)
        self.definition = try container.decode(String.self, forKey: .definition)
        self.enumOptions = try container.decodeIfPresent([EnumOption].self, forKey: .enumOptions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.validationType, forKey: .validationType)
        try container.encode(self.definition, forKey: .definition)
        try container.encodeIfPresent(self.enumOptions, forKey: .enumOptions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case validationType
        case definition
        case enumOptions
    }
}