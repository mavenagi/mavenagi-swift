import Foundation

public enum BotLogicItem: Codable, Hashable, Sendable {
    case actions(Actions)
    case charters(Charters)
    case form(Form)
    case intelligentFields(IntelligentFields)
    case knowledge(Knowledge)
    case safety(Safety)
    case segments(Segments)
    case steering(Steering)
    case user(User)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .type)
        switch discriminant {
        case "actions":
            self = .actions(try Actions(from: decoder))
        case "charters":
            self = .charters(try Charters(from: decoder))
        case "form":
            self = .form(try Form(from: decoder))
        case "intelligentFields":
            self = .intelligentFields(try IntelligentFields(from: decoder))
        case "knowledge":
            self = .knowledge(try Knowledge(from: decoder))
        case "safety":
            self = .safety(try Safety(from: decoder))
        case "segments":
            self = .segments(try Segments(from: decoder))
        case "steering":
            self = .steering(try Steering(from: decoder))
        case "user":
            self = .user(try User(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        switch self {
        case .actions(let data):
            try data.encode(to: encoder)
        case .charters(let data):
            try data.encode(to: encoder)
        case .form(let data):
            try data.encode(to: encoder)
        case .intelligentFields(let data):
            try data.encode(to: encoder)
        case .knowledge(let data):
            try data.encode(to: encoder)
        case .safety(let data):
            try data.encode(to: encoder)
        case .segments(let data):
            try data.encode(to: encoder)
        case .steering(let data):
            try data.encode(to: encoder)
        case .user(let data):
            try data.encode(to: encoder)
        }
    }

    public struct Knowledge: Codable, Hashable, Sendable {
        public let type: String = "knowledge"
        /// The knowledge documents the agent retrieved and reviewed for this response.
        public let knowledgeReviewed: [BotLogicKnowledgeDetail]
        /// The knowledge documents the response text cites, whether or not they have a URL.
        public let knowledgeUtilized: [BotLogicKnowledgeDetail]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            knowledgeReviewed: [BotLogicKnowledgeDetail],
            knowledgeUtilized: [BotLogicKnowledgeDetail],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.knowledgeReviewed = knowledgeReviewed
            self.knowledgeUtilized = knowledgeUtilized
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.knowledgeReviewed = try container.decode([BotLogicKnowledgeDetail].self, forKey: .knowledgeReviewed)
            self.knowledgeUtilized = try container.decode([BotLogicKnowledgeDetail].self, forKey: .knowledgeUtilized)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.knowledgeReviewed, forKey: .knowledgeReviewed)
            try container.encode(self.knowledgeUtilized, forKey: .knowledgeUtilized)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case knowledgeReviewed
            case knowledgeUtilized
        }
    }

    public struct Actions: Codable, Hashable, Sendable {
        public let type: String = "actions"
        public let actionsReviewed: [BotLogicActionReviewedDetail]
        public let actionsExecuted: [BotLogicActionExecutedDetail]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            actionsReviewed: [BotLogicActionReviewedDetail],
            actionsExecuted: [BotLogicActionExecutedDetail],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.actionsReviewed = actionsReviewed
            self.actionsExecuted = actionsExecuted
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.actionsReviewed = try container.decode([BotLogicActionReviewedDetail].self, forKey: .actionsReviewed)
            self.actionsExecuted = try container.decode([BotLogicActionExecutedDetail].self, forKey: .actionsExecuted)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.actionsReviewed, forKey: .actionsReviewed)
            try container.encode(self.actionsExecuted, forKey: .actionsExecuted)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case actionsReviewed
            case actionsExecuted
        }
    }

    public struct Form: Codable, Hashable, Sendable {
        public let type: String = "form"
        public let actionParameters: [String: ActionExecutionParamValue]
        public let executionResult: String?
        public let executionError: String?
        /// Structured data the action returned alongside its text result. Absent for actions that returned only text.
        public let data: [String: JSONValue]?
        /// When the action invocation started. Absent for actions executed before per-action timing was recorded, and for an invocation that never returned — see `durationMs`.
        public let startedAt: Date?
        /// How long the action invocation took, in milliseconds. Measures the invocation itself, not the agent's surrounding reasoning.
        /// 
        /// Absent in two cases: actions executed before per-action timing was recorded, and actions whose invocation never returned a result — it timed out, or threw before completing. The second case matters when aggregating: the attempts with no duration are disproportionately the slowest ones, so a percentile computed over this field alone is biased low. Count `executionError` alongside it rather than treating absent as "fast".
        public let durationMs: Int64?
        /// How the conversation's `simulationContext` mocks handled this action, including when a fixed response was a failure. Absent outside a simulation that sets `actionMocks` or `defaultActionBehavior`, on actions recorded before this was tracked, and on an action the agent ran by itself that timed out or threw before returning a result.
        public let mockOutcome: MockOutcome?
        public let actionId: EntityIdWithoutAgent
        public let actionName: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            actionParameters: [String: ActionExecutionParamValue],
            executionResult: String? = nil,
            executionError: String? = nil,
            data: [String: JSONValue]? = nil,
            startedAt: Date? = nil,
            durationMs: Int64? = nil,
            mockOutcome: MockOutcome? = nil,
            actionId: EntityIdWithoutAgent,
            actionName: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.actionParameters = actionParameters
            self.executionResult = executionResult
            self.executionError = executionError
            self.data = data
            self.startedAt = startedAt
            self.durationMs = durationMs
            self.mockOutcome = mockOutcome
            self.actionId = actionId
            self.actionName = actionName
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.actionParameters = try container.decode([String: ActionExecutionParamValue].self, forKey: .actionParameters)
            self.executionResult = try container.decodeIfPresent(String.self, forKey: .executionResult)
            self.executionError = try container.decodeIfPresent(String.self, forKey: .executionError)
            self.data = try container.decodeIfPresent([String: JSONValue].self, forKey: .data)
            self.startedAt = try container.decodeIfPresent(Date.self, forKey: .startedAt)
            self.durationMs = try container.decodeIfPresent(Int64.self, forKey: .durationMs)
            self.mockOutcome = try container.decodeIfPresent(MockOutcome.self, forKey: .mockOutcome)
            self.actionId = try container.decode(EntityIdWithoutAgent.self, forKey: .actionId)
            self.actionName = try container.decode(String.self, forKey: .actionName)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.actionParameters, forKey: .actionParameters)
            try container.encodeIfPresent(self.executionResult, forKey: .executionResult)
            try container.encodeIfPresent(self.executionError, forKey: .executionError)
            try container.encodeIfPresent(self.data, forKey: .data)
            try container.encodeIfPresent(self.startedAt, forKey: .startedAt)
            try container.encodeIfPresent(self.durationMs, forKey: .durationMs)
            try container.encodeIfPresent(self.mockOutcome, forKey: .mockOutcome)
            try container.encode(self.actionId, forKey: .actionId)
            try container.encode(self.actionName, forKey: .actionName)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case actionParameters
            case executionResult
            case executionError
            case data
            case startedAt
            case durationMs
            case mockOutcome
            case actionId
            case actionName
        }
    }

    public struct Safety: Codable, Hashable, Sendable {
        public let type: String = "safety"
        public let safetyCheckPassed: Bool
        /// If the safety check failed, this contains more details about the failure.
        public let report: SafetyCheckReport?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            safetyCheckPassed: Bool,
            report: SafetyCheckReport? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.safetyCheckPassed = safetyCheckPassed
            self.report = report
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.safetyCheckPassed = try container.decode(Bool.self, forKey: .safetyCheckPassed)
            self.report = try container.decodeIfPresent(SafetyCheckReport.self, forKey: .report)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.safetyCheckPassed, forKey: .safetyCheckPassed)
            try container.encodeIfPresent(self.report, forKey: .report)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case safetyCheckPassed
            case report
        }
    }

    public struct User: Codable, Hashable, Sendable {
        public let type: String = "user"
        public let userData: [String: String]
        /// The user's name, when one can be determined from their user data. Absent otherwise — how a name is derived may broaden over time, so treat this as a display convenience rather than an identifier.
        public let displayName: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            userData: [String: String],
            displayName: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.userData = userData
            self.displayName = displayName
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.userData = try container.decode([String: String].self, forKey: .userData)
            self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.userData, forKey: .userData)
            try container.encodeIfPresent(self.displayName, forKey: .displayName)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case userData
            case displayName
        }
    }

    public struct Segments: Codable, Hashable, Sendable {
        public let type: String = "segments"
        public let matchingSegmentIds: [EntityId]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            matchingSegmentIds: [EntityId],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.matchingSegmentIds = matchingSegmentIds
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.matchingSegmentIds = try container.decode([EntityId].self, forKey: .matchingSegmentIds)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.matchingSegmentIds, forKey: .matchingSegmentIds)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case matchingSegmentIds
        }
    }

    public struct IntelligentFields: Codable, Hashable, Sendable {
        public let type: String = "intelligentFields"
        /// The fields and their values, as evaluated before the request's first step.
        public let refreshedFields: [BotLogicIntelligentFieldDetail]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            refreshedFields: [BotLogicIntelligentFieldDetail],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.refreshedFields = refreshedFields
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.refreshedFields = try container.decode([BotLogicIntelligentFieldDetail].self, forKey: .refreshedFields)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.refreshedFields, forKey: .refreshedFields)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case refreshedFields
        }
    }

    public struct Charters: Codable, Hashable, Sendable {
        public let type: String = "charters"
        /// Charters that matched the conversation state and were used to generate this response.
        public let matchedCharters: [BotLogicCharterDetail]
        /// True when too many charters fit the initial criteria and evaluation was cut short. The matchedCharters list may be incomplete.
        public let evaluationTruncated: Bool
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            matchedCharters: [BotLogicCharterDetail],
            evaluationTruncated: Bool,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.matchedCharters = matchedCharters
            self.evaluationTruncated = evaluationTruncated
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.matchedCharters = try container.decode([BotLogicCharterDetail].self, forKey: .matchedCharters)
            self.evaluationTruncated = try container.decode(Bool.self, forKey: .evaluationTruncated)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.matchedCharters, forKey: .matchedCharters)
            try container.encode(self.evaluationTruncated, forKey: .evaluationTruncated)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case matchedCharters
            case evaluationTruncated
        }
    }

    public struct Steering: Codable, Hashable, Sendable {
        public let type: String = "steering"
        /// The ask type that triggered this response.
        public let askType: AskType
        /// The steering text the agent was given, if any.
        public let text: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            askType: AskType,
            text: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.askType = askType
            self.text = text
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.askType = try container.decode(AskType.self, forKey: .askType)
            self.text = try container.decodeIfPresent(String.self, forKey: .text)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.askType, forKey: .askType)
            try container.encodeIfPresent(self.text, forKey: .text)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case askType
            case text
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}