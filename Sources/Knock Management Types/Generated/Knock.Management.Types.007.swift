public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalRequest: Hashable, Sendable, JSON.Coded {
        public var condition: Knock.Management.GoalCondition
        public var name: String
        public var description: String?

        public init(condition: Knock.Management.GoalCondition, name: String, description: String? = nil) {
            self.condition = condition
            self.name = name
            self.description = description
        }
    }
}
