public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageDeliveryLogResponse: Hashable, Sendable, JSON.Coded {
        public var body: Knock.MessageDeliveryLogResponse.Body?
        public var headers: JSON?
        public var status: Int64?

        public init(body: Knock.MessageDeliveryLogResponse.Body? = nil, headers: JSON? = nil, status: Int64? = nil) {
            self.body = body
            self.headers = headers
            self.status = status
        }
    }
}

extension Knock.MessageDeliveryLogResponse.Body {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.MessageDeliveryLogResponse {
    public enum Body: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}
