public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowAIAgentStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var settings: Knock.Management.WorkflowAIAgentStep.Settings
        public let type: Knock.Management.WorkflowAIAgentStep.TypeValue
        public var conditions: Knock.Management.WorkflowAIAgentStep.Conditions?
        public var description: String?
        public var name: String?

        public init(
            ref: String,
            settings: Knock.Management.WorkflowAIAgentStep.Settings,
            conditions: Knock.Management.WorkflowAIAgentStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil
        ) {
            self.ref = ref
            self.settings = settings
            self.conditions = conditions
            self.description = description
            self.name = name
            self.type = .aiAgent
        }

        private init(
            ref: String,
            settings: Knock.Management.WorkflowAIAgentStep.Settings,
            type: Knock.Management.WorkflowAIAgentStep.TypeValue,
            conditions: Knock.Management.WorkflowAIAgentStep.Conditions?,
            description: String?,
            name: String?
        ) {
            self.ref = ref
            self.settings = settings
            self.type = type
            self.conditions = conditions
            self.description = description
            self.name = name
        }
    }
}

extension Knock.Management.WorkflowAIAgentStep.Conditions {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .conditionGroup(try Knock.Management.ConditionGroup.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conditionGroup(let value): try Knock.Management.ConditionGroup.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowAIAgentStep.Settings.Model {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anthropic:claude-haiku-4-5": .anthropicClaudeHaiku45
            case "anthropic:claude-sonnet-5": .anthropicClaudeSonnet5
            case "anthropic:claude-opus-5": .anthropicClaudeOpus5
            case "anthropic:claude-sonnet-4-5": .anthropicClaudeSonnet45
            case "anthropic:claude-sonnet-4-6": .anthropicClaudeSonnet46
            case "anthropic:claude-opus-4-5": .anthropicClaudeOpus45
            case "anthropic:claude-opus-4-6": .anthropicClaudeOpus46
            case "openai:gpt-5.6-sol": .openaiGpt56Sol
            case "openai:gpt-5.6-terra": .openaiGpt56Terra
            case "openai:gpt-5.6-luna": .openaiGpt56Luna
            case "openai:gpt-5.2-chat-latest": .openaiGpt52ChatLatest
            case "openai:gpt-5.2": .openaiGpt52
            case "openai:gpt-5.2-pro": .openaiGpt52Pro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anthropicClaudeHaiku45: "anthropic:claude-haiku-4-5"
        case .anthropicClaudeSonnet5: "anthropic:claude-sonnet-5"
        case .anthropicClaudeOpus5: "anthropic:claude-opus-5"
        case .anthropicClaudeSonnet45: "anthropic:claude-sonnet-4-5"
        case .anthropicClaudeSonnet46: "anthropic:claude-sonnet-4-6"
        case .anthropicClaudeOpus45: "anthropic:claude-opus-4-5"
        case .anthropicClaudeOpus46: "anthropic:claude-opus-4-6"
        case .openaiGpt56Sol: "openai:gpt-5.6-sol"
        case .openaiGpt56Terra: "openai:gpt-5.6-terra"
        case .openaiGpt56Luna: "openai:gpt-5.6-luna"
        case .openaiGpt52ChatLatest: "openai:gpt-5.2-chat-latest"
        case .openaiGpt52: "openai:gpt-5.2"
        case .openaiGpt52Pro: "openai:gpt-5.2-pro"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowAIAgentStep.Settings.ResponseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowAIAgentStep.Settings {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anthropicClaudeHaiku45
        case anthropicClaudeSonnet5
        case anthropicClaudeOpus5
        case anthropicClaudeSonnet45
        case anthropicClaudeSonnet46
        case anthropicClaudeOpus45
        case anthropicClaudeOpus46
        case openaiGpt56Sol
        case openaiGpt56Terra
        case openaiGpt56Luna
        case openaiGpt52ChatLatest
        case openaiGpt52
        case openaiGpt52Pro
        case other(String)
    }
}

extension Knock.Management.WorkflowAIAgentStep.Settings {
    public enum ResponseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case other(String)
    }
}

extension Knock.Management.WorkflowAIAgentStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowAIAgentStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowAIAgentStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var model: Knock.Management.WorkflowAIAgentStep.Settings.Model
        public var requestPrompt: String
        public var responseType: Knock.Management.WorkflowAIAgentStep.Settings.ResponseType
        public var haltOnError: Bool?
        public var responseSchema: String?
        public var webSearchEnabled: Bool?

        public init(
            model: Knock.Management.WorkflowAIAgentStep.Settings.Model,
            requestPrompt: String,
            responseType: Knock.Management.WorkflowAIAgentStep.Settings.ResponseType,
            haltOnError: Bool? = nil,
            responseSchema: String? = nil,
            webSearchEnabled: Bool? = nil
        ) {
            self.model = model
            self.requestPrompt = requestPrompt
            self.responseType = responseType
            self.haltOnError = haltOnError
            self.responseSchema = responseSchema
            self.webSearchEnabled = webSearchEnabled
        }
    }
}

extension Knock.Management.WorkflowAIAgentStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgent = "ai_agent"
    }
}
