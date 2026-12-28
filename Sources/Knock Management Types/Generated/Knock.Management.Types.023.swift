public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewPartialResponse: Hashable, Sendable, JSON.Coded {
        public var result: Knock.Management.PreviewPartialResponse.Result
        public var type: Knock.Management.PreviewPartialResponse.TypeValue
        public var content: String?
        public var errors: [Knock.Management.PreviewPartialResponse.Errors]?

        public init(
            result: Knock.Management.PreviewPartialResponse.Result,
            type: Knock.Management.PreviewPartialResponse.TypeValue,
            content: String? = nil,
            errors: [Knock.Management.PreviewPartialResponse.Errors]? = nil
        ) {
            self.result = result
            self.type = type
            self.content = content
            self.errors = errors
        }
    }
}

extension Knock.Management.PreviewPartialResponse.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Knock.Management.PreviewPartialResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "text": .text
            case "json": .json
            case "markdown": .markdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .text: "text"
        case .json: "json"
        case .markdown: "markdown"
        case .other(let value): value
        }
    }
}

extension Knock.Management.PreviewPartialResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var field: String?

        public init(message: String, field: String? = nil) {
            self.message = message
            self.field = field
        }
    }
}

extension Knock.Management.PreviewPartialResponse {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case other(String)
    }
}

extension Knock.Management.PreviewPartialResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case text
        case json
        case markdown
        case other(String)
    }
}
