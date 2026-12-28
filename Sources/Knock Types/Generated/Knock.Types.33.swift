public import JSON

extension Knock {
    public enum InlineTenantRequest: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case tenantRequest(Knock.TenantRequest)
        case other(JSON)
    }
}

extension Knock.InlineTenantRequest {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["id"]) { return .tenantRequest(try Knock.TenantRequest.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .tenantRequest(let value): try Knock.TenantRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
