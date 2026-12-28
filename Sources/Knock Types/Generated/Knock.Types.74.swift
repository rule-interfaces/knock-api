public import JSON

extension Knock {
    public enum Recipient: Hashable, Sendable, JSON.Coded {
        indirect case user(Knock.User)
        indirect case object(Knock.Object)
        case other(JSON)
    }
}

extension Knock.Recipient {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["__typename", "id", "collection", "updated_at"]) { return .object(try Knock.Object.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["__typename", "id", "updated_at"]) { return .user(try Knock.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Knock.User.coder.json(value)
                case .object(let value): try Knock.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
