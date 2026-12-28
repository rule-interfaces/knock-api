public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageDeliveryLogRequest: Hashable, Sendable, JSON.Coded {
        public var body: Knock.MessageDeliveryLogRequest.Body?
        public var headers: JSON?
        public var host: String?
        public var method: Knock.MessageDeliveryLogRequest.Method?
        public var path: String?
        public var query: String?

        public init(
            body: Knock.MessageDeliveryLogRequest.Body? = nil,
            headers: JSON? = nil,
            host: String? = nil,
            method: Knock.MessageDeliveryLogRequest.Method? = nil,
            path: String? = nil,
            query: String? = nil
        ) {
            self.body = body
            self.headers = headers
            self.host = host
            self.method = method
            self.path = path
            self.query = query
        }
    }
}

extension Knock.MessageDeliveryLogRequest.Body {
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

extension Knock.MessageDeliveryLogRequest.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "DELETE": .delete
            case "PATCH": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .delete: "DELETE"
        case .patch: "PATCH"
        case .other(let value): value
        }
    }
}

extension Knock.MessageDeliveryLogRequest {
    public enum Body: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Knock.MessageDeliveryLogRequest {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}
