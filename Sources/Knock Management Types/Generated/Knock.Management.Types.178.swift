public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRandomCohortStepBranch: Hashable, Sendable, JSON.Coded {
        public var percentage: String
        public var name: String?
        public var steps: [Knock.Management.WorkflowStep]?
        public var terminates: Bool?

        public init(percentage: String, name: String? = nil, steps: [Knock.Management.WorkflowStep]? = nil, terminates: Bool? = nil) {
            self.percentage = percentage
            self.name = name
            self.steps = steps
            self.terminates = terminates
        }
    }
}
