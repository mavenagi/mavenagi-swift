import Foundation

/// The intelligent field content staged by a single edit.
public struct IntelligentFieldPayload: Codable, Hashable, Sendable {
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
    /// Display name for the intelligent field
    public let name: String
    /// A plain text description of the intelligent field.
    public let description: String?
    /// Lifecycle state for whether this field edit is evaluated by workflows. A field created in the variant starts ACTIVE, or INACTIVE while the agent is at its limit of active fields. Use PATCH to change it.
    public let status: CapabilityStatus?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        validationType: IntelligentFieldType,
        definition: String,
        enumOptions: [EnumOption]? = nil,
        name: String,
        description: String? = nil,
        status: CapabilityStatus? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.validationType = validationType
        self.definition = definition
        self.enumOptions = enumOptions
        self.name = name
        self.description = description
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.validationType = try container.decode(IntelligentFieldType.self, forKey: .validationType)
        self.definition = try container.decode(String.self, forKey: .definition)
        self.enumOptions = try container.decodeIfPresent([EnumOption].self, forKey: .enumOptions)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.status = try container.decodeIfPresent(CapabilityStatus.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.validationType, forKey: .validationType)
        try container.encode(self.definition, forKey: .definition)
        try container.encodeIfPresent(self.enumOptions, forKey: .enumOptions)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case validationType
        case definition
        case enumOptions
        case name
        case description
        case status
    }
}