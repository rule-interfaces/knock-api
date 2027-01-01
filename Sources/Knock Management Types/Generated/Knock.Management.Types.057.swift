public import JSON

extension Knock.Management {
    public enum AudienceRequest: Hashable, Sendable, JSON.Coded {
        indirect case staticAudienceRequest(Knock.Management.StaticAudienceRequest)
        indirect case dynamicAudienceRequest(Knock.Management.DynamicAudienceRequest)
        case other(JSON)
    }
}

extension Knock.Management.AudienceRequest {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("static") { return .staticAudienceRequest(try Knock.Management.StaticAudienceRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dynamic") { return .dynamicAudienceRequest(try Knock.Management.DynamicAudienceRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .staticAudienceRequest(let value): try Knock.Management.StaticAudienceRequest.coder.json(value)
                case .dynamicAudienceRequest(let value): try Knock.Management.DynamicAudienceRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
