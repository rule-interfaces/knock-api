public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestTemplate: Hashable, Sendable, JSON.Coded {
        public var method: Knock.Management.RequestTemplate.Method
        public var url: String
        public var body: String?
        public var headers: Knock.Management.RequestTemplate.Headers?
        public var queryParams: Knock.Management.RequestTemplate.QueryParams?

        public init(
            method: Knock.Management.RequestTemplate.Method,
            url: String,
            body: String? = nil,
            headers: Knock.Management.RequestTemplate.Headers? = nil,
            queryParams: Knock.Management.RequestTemplate.QueryParams? = nil
        ) {
            self.method = method
            self.url = url
            self.body = body
            self.headers = headers
            self.queryParams = queryParams
        }
    }
}

extension Knock.Management.RequestTemplate.Headers {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Knock.Management.RequestTemplate.Headers.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Knock.Management.RequestTemplate.Headers.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.RequestTemplate.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Knock.Management.RequestTemplate.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "get": .get
            case "post": .post
            case "put": .put
            case "delete": .delete
            case "patch": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "get"
        case .post: "post"
        case .put: "put"
        case .delete: "delete"
        case .patch: "patch"
        case .other(let value): value
        }
    }
}

extension Knock.Management.RequestTemplate.QueryParams {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Knock.Management.RequestTemplate.QueryParams.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Knock.Management.RequestTemplate.QueryParams.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.RequestTemplate.QueryParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Knock.Management.RequestTemplate {
    public enum Headers: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Knock.Management.RequestTemplate.Headers.List])
        case other(JSON)
    }
}

extension Knock.Management.RequestTemplate {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension Knock.Management.RequestTemplate {
    public enum QueryParams: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Knock.Management.RequestTemplate.QueryParams.List])
        case other(JSON)
    }
}
