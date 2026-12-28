public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroupAllMatch: Hashable, Sendable, JSON.Coded {
        public var all: [Knock.Management.Condition]?

        public init(all: [Knock.Management.Condition]? = nil) {
            self.all = all
        }
    }
}
