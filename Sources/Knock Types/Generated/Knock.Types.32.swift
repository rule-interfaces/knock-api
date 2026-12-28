public import JSON

extension Knock {
    public enum RecipientRequest: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inlineIdentifyUserRequest(Knock.InlineIdentifyUserRequest)
        indirect case inlineIdentifyObjectRequest(Knock.InlineIdentifyObjectRequest)
        case other(JSON)
    }
}

extension Knock.RecipientRequest {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["id", "collection"]) { return .inlineIdentifyObjectRequest(try Knock.InlineIdentifyObjectRequest.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["id"]) { return .inlineIdentifyUserRequest(try Knock.InlineIdentifyUserRequest.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .inlineIdentifyUserRequest(let value): try Knock.InlineIdentifyUserRequest.coder.json(value)
                case .inlineIdentifyObjectRequest(let value): try Knock.InlineIdentifyObjectRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
