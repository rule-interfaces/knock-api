public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewEmailLayoutResponse: Hashable, Sendable, JSON.Coded {
        public var result: Knock.Management.PreviewEmailLayoutResponse.Result
        public var errors: [Knock.Management.PreviewEmailLayoutResponse.Errors]?
        public var layout: Knock.Management.PreviewEmailLayoutResponse.Layout?

        public init(
            result: Knock.Management.PreviewEmailLayoutResponse.Result,
            errors: [Knock.Management.PreviewEmailLayoutResponse.Errors]? = nil,
            layout: Knock.Management.PreviewEmailLayoutResponse.Layout? = nil
        ) {
            self.result = result
            self.errors = errors
            self.layout = layout
        }
    }
}

extension Knock.Management.PreviewEmailLayoutResponse.Result {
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

extension Knock.Management.PreviewEmailLayoutResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var field: String?
        public var line: Int64?

        public init(message: String, field: String? = nil, line: Int64? = nil) {
            self.message = message
            self.field = field
            self.line = line
        }
    }
}

extension Knock.Management.PreviewEmailLayoutResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Layout: Hashable, Sendable, JSON.Coded {
        public var htmlBody: String?
        public var textBody: String?

        public init(htmlBody: String? = nil, textBody: String? = nil) {
            self.htmlBody = htmlBody
            self.textBody = textBody
        }
    }
}

extension Knock.Management.PreviewEmailLayoutResponse {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case other(String)
    }
}
