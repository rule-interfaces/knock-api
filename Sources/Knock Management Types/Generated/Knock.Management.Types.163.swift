public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowThrottleStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var settings: Knock.Management.WorkflowThrottleStep.Settings
        public let type: Knock.Management.WorkflowThrottleStep.TypeValue
        public var conditions: Knock.Management.WorkflowThrottleStep.Conditions?
        public var description: String?
        public var name: String?

        public init(
            ref: String,
            settings: Knock.Management.WorkflowThrottleStep.Settings,
            conditions: Knock.Management.WorkflowThrottleStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil
        ) {
            self.ref = ref
            self.settings = settings
            self.conditions = conditions
            self.description = description
            self.name = name
            self.type = .throttle
        }

        private init(
            ref: String,
            settings: Knock.Management.WorkflowThrottleStep.Settings,
            type: Knock.Management.WorkflowThrottleStep.TypeValue,
            conditions: Knock.Management.WorkflowThrottleStep.Conditions?,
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

extension Knock.Management.WorkflowThrottleStep.Conditions {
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

extension Knock.Management.WorkflowThrottleStep.Settings.ThrottleWindow {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["unit", "value"]) { return .duration(try Knock.Management.Duration.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .duration(let value): try Knock.Management.Duration.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.WorkflowThrottleStep.Settings {
    public enum ThrottleWindow: Hashable, Sendable, JSON.Coded {
        indirect case duration(Knock.Management.Duration)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowThrottleStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowThrottleStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowThrottleStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var throttleKey: String?
        public var throttleLimit: Int64?
        public var throttleWindow: Knock.Management.WorkflowThrottleStep.Settings.ThrottleWindow?
        public var throttleWindowFieldPath: String?

        public init(
            throttleKey: String? = nil,
            throttleLimit: Int64? = nil,
            throttleWindow: Knock.Management.WorkflowThrottleStep.Settings.ThrottleWindow? = nil,
            throttleWindowFieldPath: String? = nil
        ) {
            self.throttleKey = throttleKey
            self.throttleLimit = throttleLimit
            self.throttleWindow = throttleWindow
            self.throttleWindowFieldPath = throttleWindowFieldPath
        }
    }
}

extension Knock.Management.WorkflowThrottleStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case throttle
    }
}
