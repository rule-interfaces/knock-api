public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowUpdateObjectStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var settings: Knock.Management.WorkflowUpdateObjectStep.Settings
        public let type: Knock.Management.WorkflowUpdateObjectStep.TypeValue
        public var conditions: Knock.Management.WorkflowUpdateObjectStep.Conditions?
        public var description: String?
        public var name: String?

        public init(
            ref: String,
            settings: Knock.Management.WorkflowUpdateObjectStep.Settings,
            conditions: Knock.Management.WorkflowUpdateObjectStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil
        ) {
            self.ref = ref
            self.settings = settings
            self.conditions = conditions
            self.description = description
            self.name = name
            self.type = .updateObject
        }

        private init(
            ref: String,
            settings: Knock.Management.WorkflowUpdateObjectStep.Settings,
            type: Knock.Management.WorkflowUpdateObjectStep.TypeValue,
            conditions: Knock.Management.WorkflowUpdateObjectStep.Conditions?,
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

extension Knock.Management.WorkflowUpdateObjectStep.Conditions {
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

extension Knock.Management.WorkflowUpdateObjectStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowUpdateObjectStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowUpdateObjectStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var recipientGid: String
        public var updateProperties: String
        public var recipientMode: String?

        public init(recipientGid: String, updateProperties: String, recipientMode: String? = nil) {
            self.recipientGid = recipientGid
            self.updateProperties = updateProperties
            self.recipientMode = recipientMode
        }
    }
}

extension Knock.Management.WorkflowUpdateObjectStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateObject = "update_object"
    }
}
