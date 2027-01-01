public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookTemplate: Hashable, Sendable, JSON.Coded {
        public var method: Knock.Management.WebhookTemplate.Method
        public var url: String
        public var body: String?
        public var headers: [Knock.Management.WebhookTemplate.Headers]?
        public var queryParams: [Knock.Management.WebhookTemplate.QueryParams]?

        public init(
            method: Knock.Management.WebhookTemplate.Method,
            url: String,
            body: String? = nil,
            headers: [Knock.Management.WebhookTemplate.Headers]? = nil,
            queryParams: [Knock.Management.WebhookTemplate.QueryParams]? = nil
        ) {
            self.method = method
            self.url = url
            self.body = body
            self.headers = headers
            self.queryParams = queryParams
        }
    }
}

extension Knock.Management.WebhookTemplate.Method {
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

extension Knock.Management.WebhookTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Knock.Management.WebhookTemplate {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension Knock.Management.WebhookTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryParams: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}
