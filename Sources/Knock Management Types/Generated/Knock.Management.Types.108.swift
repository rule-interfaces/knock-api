public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRandomCohortStep: Hashable, Sendable, JSON.Coded {
        public var cohortBranches: [Knock.Management.WorkflowRandomCohortStepBranch]
        public var ref: String
        public let type: Knock.Management.WorkflowRandomCohortStep.TypeValue
        public var cohortKey: String?
        public var description: String?
        public var name: String?

        public init(cohortBranches: [Knock.Management.WorkflowRandomCohortStepBranch], ref: String, cohortKey: String? = nil, description: String? = nil, name: String? = nil) {
            self.cohortBranches = cohortBranches
            self.ref = ref
            self.cohortKey = cohortKey
            self.description = description
            self.name = name
            self.type = .randomCohort
        }

        private init(
            cohortBranches: [Knock.Management.WorkflowRandomCohortStepBranch],
            ref: String,
            type: Knock.Management.WorkflowRandomCohortStep.TypeValue,
            cohortKey: String?,
            description: String?,
            name: String?
        ) {
            self.cohortBranches = cohortBranches
            self.ref = ref
            self.type = type
            self.cohortKey = cohortKey
            self.description = description
            self.name = name
        }
    }
}

extension Knock.Management.WorkflowRandomCohortStep.TypeValue {
    public var description: String { rawValue }
}

extension Knock.Management.WorkflowRandomCohortStep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case randomCohort = "random_cohort"
    }
}
