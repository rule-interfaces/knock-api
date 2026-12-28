public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroupAnyMatch: Hashable, Sendable, JSON.Coded {
        public var any: [Knock.Management.ConditionGroupAnyMatch.`Any`]?

        public init(any: [Knock.Management.ConditionGroupAnyMatch.`Any`]? = nil) {
            self.any = any
        }
    }
}

extension Knock.Management.ConditionGroupAnyMatch.`Any` {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["variable", "operator"]) { return .condition(try Knock.Management.Condition.coder.parse(json: json)) }
                if json.isObject { return .conditionGroupAllMatch(try Knock.Management.ConditionGroupAllMatch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .condition(let value): try Knock.Management.Condition.coder.json(value)
                case .conditionGroupAllMatch(let value): try Knock.Management.ConditionGroupAllMatch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.ConditionGroupAnyMatch {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case condition(Knock.Management.Condition)
        indirect case conditionGroupAllMatch(Knock.Management.ConditionGroupAllMatch)
        case other(JSON)
    }
}
