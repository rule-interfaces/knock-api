public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageInfo: Hashable, Sendable, JSON.Coded {
        public var pageSize: Int64
        public var after: String?
        public var before: String?

        public init(pageSize: Int64, after: String? = nil, before: String? = nil) {
            self.pageSize = pageSize
            self.after = after
            self.before = before
        }
    }
}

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
