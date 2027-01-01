public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowBatchStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var settings: Knock.Management.WorkflowBatchStep.Settings
        public let type: Knock.Management.WorkflowBatchStep.TypeValue
        public var conditions: Knock.Management.WorkflowBatchStep.Conditions?
        public var description: String?
        public var name: String?

        public init(
            ref: String,
            settings: Knock.Management.WorkflowBatchStep.Settings,
            conditions: Knock.Management.WorkflowBatchStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil
        ) {
            self.ref = ref
            self.settings = settings
            self.conditions = conditions
            self.description = description
            self.name = name
            self.type = .batch
        }

        private init(
            ref: String,
            settings: Knock.Management.WorkflowBatchStep.Settings,
            type: Knock.Management.WorkflowBatchStep.TypeValue,
            conditions: Knock.Management.WorkflowBatchStep.Conditions?,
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

extension Knock.Management.WorkflowBatchStep.Conditions {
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

extension Knock.Management.WorkflowBatchStep.Settings.BatchExecutionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accumulate": .accumulate
            case "flush_leading": .flushLeading
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accumulate: "accumulate"
        case .flushLeading: "flush_leading"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowBatchStep.Settings.BatchOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowBatchStep.Settings.BatchWindow {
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

extension Knock.Management.WorkflowBatchStep.Settings.BatchWindowExtensionLimit {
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

extension Knock.Management.WorkflowBatchStep.Settings.BatchWindowType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "sliding": .sliding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .sliding: "sliding"
        case .other(let value): value
        }
    }
}

extension Knock.Management.WorkflowBatchStep.Settings.WorkflowVersionMode {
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

extension Knock.Management.WorkflowBatchStep.Settings {
    public enum BatchExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accumulate
        case flushLeading
        case other(String)
    }
}

extension Knock.Management.WorkflowBatchStep.Settings {
    public enum BatchOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Knock.Management.WorkflowBatchStep.Settings {
    public enum BatchWindow: Hashable, Sendable, JSON.Coded {
        indirect case duration(Knock.Management.Duration)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowBatchStep.Settings {
    public enum BatchWindowExtensionLimit: Hashable, Sendable, JSON.Coded {
        indirect case duration(Knock.Management.Duration)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowBatchStep.Settings {
    public enum BatchWindowType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case sliding
        case other(String)
    }
}

extension Knock.Management.WorkflowBatchStep.Settings {
    public enum WorkflowVersionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pinned
        case latest
        case other(String)
    }
}

extension Knock.Management.WorkflowBatchStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowBatchStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowBatchStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var batchExecutionMode: Knock.Management.WorkflowBatchStep.Settings.BatchExecutionMode?
        public var batchItemsMaxLimit: Int64?
        public var batchItemsRenderLimit: Int64?
        public var batchKey: String?
        public var batchOrder: Knock.Management.WorkflowBatchStep.Settings.BatchOrder?
        public var batchUntilFieldPath: String?
        public var batchWindow: Knock.Management.WorkflowBatchStep.Settings.BatchWindow?
        public var batchWindowExtensionLimit: Knock.Management.WorkflowBatchStep.Settings.BatchWindowExtensionLimit?
        public var batchWindowType: Knock.Management.WorkflowBatchStep.Settings.BatchWindowType?
        public var workflowVersionMode: Knock.Management.WorkflowBatchStep.Settings.WorkflowVersionMode?

        public init(
            batchExecutionMode: Knock.Management.WorkflowBatchStep.Settings.BatchExecutionMode? = nil,
            batchItemsMaxLimit: Int64? = nil,
            batchItemsRenderLimit: Int64? = nil,
            batchKey: String? = nil,
            batchOrder: Knock.Management.WorkflowBatchStep.Settings.BatchOrder? = nil,
            batchUntilFieldPath: String? = nil,
            batchWindow: Knock.Management.WorkflowBatchStep.Settings.BatchWindow? = nil,
            batchWindowExtensionLimit: Knock.Management.WorkflowBatchStep.Settings.BatchWindowExtensionLimit? = nil,
            batchWindowType: Knock.Management.WorkflowBatchStep.Settings.BatchWindowType? = nil,
            workflowVersionMode: Knock.Management.WorkflowBatchStep.Settings.WorkflowVersionMode? = nil
        ) {
            self.batchExecutionMode = batchExecutionMode
            self.batchItemsMaxLimit = batchItemsMaxLimit
            self.batchItemsRenderLimit = batchItemsRenderLimit
            self.batchKey = batchKey
            self.batchOrder = batchOrder
            self.batchUntilFieldPath = batchUntilFieldPath
            self.batchWindow = batchWindow
            self.batchWindowExtensionLimit = batchWindowExtensionLimit
            self.batchWindowType = batchWindowType
            self.workflowVersionMode = workflowVersionMode
        }
    }
}

extension Knock.Management.WorkflowBatchStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batch
    }
}
