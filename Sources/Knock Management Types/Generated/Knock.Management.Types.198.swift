public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowFetchStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var settings: Knock.Management.ReusableRequestSettings
        public let type: Knock.Management.WorkflowFetchStep.TypeValue
        public var conditions: Knock.Management.WorkflowFetchStep.Conditions?
        public var description: String?
        public var name: String?
        public var reusableStepKey: String?

        public init(
            ref: String,
            settings: Knock.Management.ReusableRequestSettings,
            conditions: Knock.Management.WorkflowFetchStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil,
            reusableStepKey: String? = nil
        ) {
            self.ref = ref
            self.settings = settings
            self.conditions = conditions
            self.description = description
            self.name = name
            self.reusableStepKey = reusableStepKey
            self.type = .httpFetch
        }

        private init(
            ref: String,
            settings: Knock.Management.ReusableRequestSettings,
            type: Knock.Management.WorkflowFetchStep.TypeValue,
            conditions: Knock.Management.WorkflowFetchStep.Conditions?,
            description: String?,
            name: String?,
            reusableStepKey: String?
        ) {
            self.ref = ref
            self.settings = settings
            self.type = type
            self.conditions = conditions
            self.description = description
            self.name = name
            self.reusableStepKey = reusableStepKey
        }
    }
}

extension Knock.Management.WorkflowFetchStep.Conditions {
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

extension Knock.Management.WorkflowFetchStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowFetchStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowFetchStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpFetch = "http_fetch"
    }
}
