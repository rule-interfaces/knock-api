public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReusableRequestSettings: Hashable, Sendable, JSON.Coded {
        public var method: Knock.Management.ReusableRequestSettings.Method
        public var body: String?
        public var dataInputSchema: JSON?
        public var dataInputValuesStr: String?
        public var headers: Knock.Management.ReusableRequestSettings.Headers?
        public var queryParams: Knock.Management.ReusableRequestSettings.QueryParams?
        public var responsePath: String?
        public var signingKey: String?
        public var url: String?

        public init(
            method: Knock.Management.ReusableRequestSettings.Method,
            body: String? = nil,
            dataInputSchema: JSON? = nil,
            dataInputValuesStr: String? = nil,
            headers: Knock.Management.ReusableRequestSettings.Headers? = nil,
            queryParams: Knock.Management.ReusableRequestSettings.QueryParams? = nil,
            responsePath: String? = nil,
            signingKey: String? = nil,
            url: String? = nil
        ) {
            self.method = method
            self.body = body
            self.dataInputSchema = dataInputSchema
            self.dataInputValuesStr = dataInputValuesStr
            self.headers = headers
            self.queryParams = queryParams
            self.responsePath = responsePath
            self.signingKey = signingKey
            self.url = url
        }
    }
}

extension Knock.Management.ReusableRequestSettings.Headers {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Knock.Management.ReusableRequestSettings.Headers.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Knock.Management.ReusableRequestSettings.Headers.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.ReusableRequestSettings.Headers {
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

extension Knock.Management.ReusableRequestSettings.Method {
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

extension Knock.Management.ReusableRequestSettings.QueryParams {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Knock.Management.ReusableRequestSettings.QueryParams.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Knock.Management.ReusableRequestSettings.QueryParams.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.ReusableRequestSettings.QueryParams {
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

extension Knock.Management.ReusableRequestSettings {
    public enum Headers: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Knock.Management.ReusableRequestSettings.Headers.List])
        case other(JSON)
    }
}

extension Knock.Management.ReusableRequestSettings {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension Knock.Management.ReusableRequestSettings {
    public enum QueryParams: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Knock.Management.ReusableRequestSettings.QueryParams.List])
        case other(JSON)
    }
}
