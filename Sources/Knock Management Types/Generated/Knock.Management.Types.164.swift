public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTriggerWorkflowStep: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var settings: Knock.Management.WorkflowTriggerWorkflowStep.Settings
        public let type: Knock.Management.WorkflowTriggerWorkflowStep.TypeValue
        public var conditions: Knock.Management.WorkflowTriggerWorkflowStep.Conditions?
        public var description: String?
        public var name: String?

        public init(
            ref: String,
            settings: Knock.Management.WorkflowTriggerWorkflowStep.Settings,
            conditions: Knock.Management.WorkflowTriggerWorkflowStep.Conditions? = nil,
            description: String? = nil,
            name: String? = nil
        ) {
            self.ref = ref
            self.settings = settings
            self.conditions = conditions
            self.description = description
            self.name = name
            self.type = .triggerWorkflow
        }

        private init(
            ref: String,
            settings: Knock.Management.WorkflowTriggerWorkflowStep.Settings,
            type: Knock.Management.WorkflowTriggerWorkflowStep.TypeValue,
            conditions: Knock.Management.WorkflowTriggerWorkflowStep.Conditions?,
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

extension Knock.Management.WorkflowTriggerWorkflowStep.Conditions {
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

extension Knock.Management.WorkflowTriggerWorkflowStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowTriggerWorkflowStep {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowTriggerWorkflowStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var actor: String?
        public var cancellationKey: String?
        public var data: String?
        public var recipients: String?
        public var tenant: String?
        public var workflowKey: String?

        public init(actor: String? = nil, cancellationKey: String? = nil, data: String? = nil, recipients: String? = nil, tenant: String? = nil, workflowKey: String? = nil) {
            self.actor = actor
            self.cancellationKey = cancellationKey
            self.data = data
            self.recipients = recipients
            self.tenant = tenant
            self.workflowKey = workflowKey
        }
    }
}

extension Knock.Management.WorkflowTriggerWorkflowStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case triggerWorkflow = "trigger_workflow"
    }
}
