public import JSON

extension Knock.Management {
    public enum ConditionGroup: Hashable, Sendable, JSON.Coded {
        indirect case conditionGroupAllMatch(Knock.Management.ConditionGroupAllMatch)
        indirect case conditionGroupAnyMatch(Knock.Management.ConditionGroupAnyMatch)
        case other(JSON)
    }
}

extension Knock.Management.ConditionGroup {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .conditionGroupAllMatch(try Knock.Management.ConditionGroupAllMatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .conditionGroupAnyMatch(try Knock.Management.ConditionGroupAnyMatch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conditionGroupAllMatch(let value): try Knock.Management.ConditionGroupAllMatch.coder.json(value)
                case .conditionGroupAnyMatch(let value): try Knock.Management.ConditionGroupAnyMatch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
