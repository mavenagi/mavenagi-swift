import Foundation

public struct ConversationTableRequest: Codable, Hashable, Sendable {
    /// Optional filter applied to refine the conversation data before processing.
    /// 
    /// The filter's defaults apply even when it is omitted: simulations and conversations that
    /// aren't eligible for billing are left out. To count every conversation, set
    /// `simulationFilter` to `ALL` and list every billing status in `billable`.
    public let conversationFilter: ConversationFilter?
    /// IANA timezone identifier (e.g., "America/Los_Angeles").
    /// When provided, time-based groupings (e.g., DAY) and date filters are evaluated in this timezone;
    /// otherwise UTC is used.
    public let timezone: String?
    /// Defines the time interval for grouping data. If specified, data is grouped accordingly  based on the time they were created. Example: If set to "DAY," data will be aggregated by day.
    public let timeGrouping: TimeInterval?
    /// Specifies the fields by which data should be grouped. Each unique combination forms a row.
    /// At most 3 fields.
    /// If multiple fields are provided, the result is grouped by their unique value combinations.
    /// If empty, all data is aggregated into a single row.
    /// A conversation with no value for a grouped field is left out of every row. The one
    /// exception is `Variant`, which counts conversations without one under `BEFORE_VERSIONING`.
    /// With several groupings, a conversation must have a value for every grouped field to be
    /// counted, so grouping by fields that are often empty, such as `QualityReason`, can return
    /// few or no rows. Group by fewer fields, or filter, to count those conversations.
    /// Note: The field `CreatedAt` should not be used here, all time-based grouping should be done using the `timeGrouping` field.
    public let fieldGroupings: [ConversationGroupBy]
    /// Specifies the metrics to be displayed as columns. Column headers act as keys, with computed metric values as their mapped values. There needs to be at least one column definition in the table request.
    public let columnDefinitions: [ConversationColumnDefinition]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        conversationFilter: ConversationFilter? = nil,
        timezone: String? = nil,
        timeGrouping: TimeInterval? = nil,
        fieldGroupings: [ConversationGroupBy],
        columnDefinitions: [ConversationColumnDefinition],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.conversationFilter = conversationFilter
        self.timezone = timezone
        self.timeGrouping = timeGrouping
        self.fieldGroupings = fieldGroupings
        self.columnDefinitions = columnDefinitions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.conversationFilter = try container.decodeIfPresent(ConversationFilter.self, forKey: .conversationFilter)
        self.timezone = try container.decodeIfPresent(String.self, forKey: .timezone)
        self.timeGrouping = try container.decodeIfPresent(TimeInterval.self, forKey: .timeGrouping)
        self.fieldGroupings = try container.decode([ConversationGroupBy].self, forKey: .fieldGroupings)
        self.columnDefinitions = try container.decode([ConversationColumnDefinition].self, forKey: .columnDefinitions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.conversationFilter, forKey: .conversationFilter)
        try container.encodeIfPresent(self.timezone, forKey: .timezone)
        try container.encodeIfPresent(self.timeGrouping, forKey: .timeGrouping)
        try container.encode(self.fieldGroupings, forKey: .fieldGroupings)
        try container.encode(self.columnDefinitions, forKey: .columnDefinitions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case conversationFilter
        case timezone
        case timeGrouping
        case fieldGroupings
        case columnDefinitions
    }
}