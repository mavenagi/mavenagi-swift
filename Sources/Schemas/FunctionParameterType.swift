import Foundation

public enum FunctionParameterType: String, Codable, Hashable, CaseIterable, Sendable {
    /// A JSON string.
    case string = "STRING"
    /// A JSON number.
    case number = "NUMBER"
    /// A JSON boolean.
    case boolean = "BOOLEAN"
    /// A JSON object.
    case object = "OBJECT"
    /// A JSON array.
    case array = "ARRAY"
}