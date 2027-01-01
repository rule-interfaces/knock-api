public import JSON

extension Knock.Management {
    public enum Audience: Hashable, Sendable, JSON.Coded {
        indirect case staticAudience(Knock.Management.StaticAudience)
        indirect case dynamicAudience(Knock.Management.DynamicAudience)
        case other(JSON)
    }
}

extension Knock.Management.Audience {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("static") { return .staticAudience(try Knock.Management.StaticAudience.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dynamic") { return .dynamicAudience(try Knock.Management.DynamicAudience.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .staticAudience(let value): try Knock.Management.StaticAudience.coder.json(value)
                case .dynamicAudience(let value): try Knock.Management.DynamicAudience.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
