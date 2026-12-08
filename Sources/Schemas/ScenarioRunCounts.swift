import Foundation

/// How many of a run's results are in each status.
public struct ScenarioRunCounts: Codable, Hashable, Sendable {
    public let pending: Int
    public let running: Int
    public let passed: Int
    public let failed: Int
    public let error: Int
    public let timedOut: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        pending: Int,
        running: Int,
        passed: Int,
        failed: Int,
        error: Int,
        timedOut: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.pending = pending
        self.running = running
        self.passed = passed
        self.failed = failed
        self.error = error
        self.timedOut = timedOut
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.pending = try container.decode(Int.self, forKey: .pending)
        self.running = try container.decode(Int.self, forKey: .running)
        self.passed = try container.decode(Int.self, forKey: .passed)
        self.failed = try container.decode(Int.self, forKey: .failed)
        self.error = try container.decode(Int.self, forKey: .error)
        self.timedOut = try container.decode(Int.self, forKey: .timedOut)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.pending, forKey: .pending)
        try container.encode(self.running, forKey: .running)
        try container.encode(self.passed, forKey: .passed)
        try container.encode(self.failed, forKey: .failed)
        try container.encode(self.error, forKey: .error)
        try container.encode(self.timedOut, forKey: .timedOut)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case pending
        case running
        case passed
        case failed
        case error
        case timedOut
    }
}