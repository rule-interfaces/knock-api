public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowBranchStep: Hashable, Sendable, JSON.Coded {
        public var branches: [Knock.Management.WorkflowBranchStep.Branches]
        public var ref: String
        public let type: Knock.Management.WorkflowBranchStep.TypeValue
        public var description: String?
        public var name: String?

        public init(branches: [Knock.Management.WorkflowBranchStep.Branches], ref: String, description: String? = nil, name: String? = nil) {
            self.branches = branches
            self.ref = ref
            self.description = description
            self.name = name
            self.type = .branch
        }

        private init(branches: [Knock.Management.WorkflowBranchStep.Branches], ref: String, type: Knock.Management.WorkflowBranchStep.TypeValue, description: String?, name: String?) {
            self.branches = branches
            self.ref = ref
            self.type = type
            self.description = description
            self.name = name
        }
    }
}

extension Knock.Management.WorkflowBranchStep.Branches.Conditions {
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

extension Knock.Management.WorkflowBranchStep.Branches {
    public enum Conditions: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroup(Knock.Management.ConditionGroup)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowBranchStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowBranchStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branches: Hashable, Sendable, JSON.Coded {
        public var conditions: Knock.Management.WorkflowBranchStep.Branches.Conditions?
        public var name: String?
        public var steps: [Knock.Management.WorkflowStep]?
        public var terminates: Bool?

        public init(conditions: Knock.Management.WorkflowBranchStep.Branches.Conditions? = nil, name: String? = nil, steps: [Knock.Management.WorkflowStep]? = nil, terminates: Bool? = nil) {
            self.conditions = conditions
            self.name = name
            self.steps = steps
            self.terminates = terminates
        }
    }
}

extension Knock.Management.WorkflowBranchStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case branch
    }
}
