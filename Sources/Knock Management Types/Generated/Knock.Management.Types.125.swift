public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowDelayStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var settings: Knock.Management.WorkflowDelayStep.Settings
        public let type: Knock.Management.WorkflowDelayStep.TypeValue
        public var conditions: Knock.Management.WorkflowDelayStep.Conditions?
        public var description: String?
        public var name: String?

        public init(
            ref: String,
            settings: Knock.Management.WorkflowDelayStep.Settings,
            conditions: Knock.Management.WorkflowDelayStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil
        ) {
            self.ref = ref
            self.settings = settings
            self.conditions = conditions
            self.description = description
            self.name = name
            self.type = .delay
        }

        private init(
            ref: String,
            settings: Knock.Management.WorkflowDelayStep.Settings,
            type: Knock.Management.WorkflowDelayStep.TypeValue,
            conditions: Knock.Management.WorkflowDelayStep.Conditions?,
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

extension Knock.Management.WorkflowDelayStep.Conditions {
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

extension Knock.Management.WorkflowDelayStep.Settings.DelayFor {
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

extension Knock.Management.WorkflowDelayStep.Settings.WorkflowVersionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pinned": .pinned
            case "latest": .latest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pinned: "pinned"
        case .latest: "latest"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowDelayStep.Settings {
    public enum DelayFor: Hashable, Sendable, JSON.Coded {
        indirect case duration(Knock.Management.Duration)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowDelayStep.Settings {
    public enum WorkflowVersionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pinned
        case latest
        case other(String)
    }
}

extension Knock.Management.WorkflowDelayStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowDelayStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowDelayStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var delayFor: Knock.Management.WorkflowDelayStep.Settings.DelayFor?
        public var delayUntilFieldPath: String?
        public var delayUntilTimeWindows: [Knock.Management.DelayTimeWindow]?
        public var workflowVersionMode: Knock.Management.WorkflowDelayStep.Settings.WorkflowVersionMode?

        public init(
            delayFor: Knock.Management.WorkflowDelayStep.Settings.DelayFor? = nil,
            delayUntilFieldPath: String? = nil,
            delayUntilTimeWindows: [Knock.Management.DelayTimeWindow]? = nil,
            workflowVersionMode: Knock.Management.WorkflowDelayStep.Settings.WorkflowVersionMode? = nil
        ) {
            self.delayFor = delayFor
            self.delayUntilFieldPath = delayUntilFieldPath
            self.delayUntilTimeWindows = delayUntilTimeWindows
            self.workflowVersionMode = workflowVersionMode
        }
    }
}

extension Knock.Management.WorkflowDelayStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case delay
    }
}
