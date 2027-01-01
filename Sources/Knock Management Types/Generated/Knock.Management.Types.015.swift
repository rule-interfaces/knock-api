public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewWorkflowTemplateResponse: Hashable, Sendable, JSON.Coded {
        public var contentType: Knock.Management.PreviewWorkflowTemplateResponse.ContentType
        public var result: Knock.Management.PreviewWorkflowTemplateResponse.Result
        public var template: Knock.Management.PreviewWorkflowTemplateResponse.Template

        public init(
            contentType: Knock.Management.PreviewWorkflowTemplateResponse.ContentType,
            result: Knock.Management.PreviewWorkflowTemplateResponse.Result,
            template: Knock.Management.PreviewWorkflowTemplateResponse.Template
        ) {
            self.contentType = contentType
            self.result = result
            self.template = template
        }
    }
}

extension Knock.Management.PreviewWorkflowTemplateResponse.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "in_app_feed": .inAppFeed
            case "push": .push
            case "chat": .chat
            case "sms": .sms
            case "http": .http
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .inAppFeed: "in_app_feed"
        case .push: "push"
        case .chat: "chat"
        case .sms: "sms"
        case .http: "http"
        case .other(let value): value
        }
    }
}

extension Knock.Management.PreviewWorkflowTemplateResponse.Result {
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

extension Knock.Management.PreviewWorkflowTemplateResponse.Template {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["subject", "settings"]) { return .emailTemplate(try Knock.Management.EmailTemplate.coder.parse(json: json)) }
                if json.isObject && Knock.Management.has(json, ["text_body", "settings"]) { return .pushTemplate(try Knock.Management.PushTemplate.coder.parse(json: json)) }
                if json.isObject && Knock.Management.has(json, ["url", "method"]) { return .requestTemplate(try Knock.Management.RequestTemplate.coder.parse(json: json)) }
                if json.isObject && Knock.Management.has(json, ["markdown_body"]) { return .inAppFeedTemplate(try Knock.Management.InAppFeedTemplate.coder.parse(json: json)) }
                if json.isObject && Knock.Management.has(json, ["text_body"]) { return .smsTemplate(try Knock.Management.SmsTemplate.coder.parse(json: json)) }
                if json.isObject { return .chatTemplate(try Knock.Management.ChatTemplate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .emailTemplate(let value): try Knock.Management.EmailTemplate.coder.json(value)
                case .inAppFeedTemplate(let value): try Knock.Management.InAppFeedTemplate.coder.json(value)
                case .pushTemplate(let value): try Knock.Management.PushTemplate.coder.json(value)
                case .chatTemplate(let value): try Knock.Management.ChatTemplate.coder.json(value)
                case .smsTemplate(let value): try Knock.Management.SmsTemplate.coder.json(value)
                case .requestTemplate(let value): try Knock.Management.RequestTemplate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.PreviewWorkflowTemplateResponse {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case inAppFeed
        case push
        case chat
        case sms
        case http
        case other(String)
    }
}

extension Knock.Management.PreviewWorkflowTemplateResponse {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case other(String)
    }
}

extension Knock.Management.PreviewWorkflowTemplateResponse {
    public enum Template: Hashable, Sendable, JSON.Coded {
        indirect case emailTemplate(Knock.Management.EmailTemplate)
        indirect case inAppFeedTemplate(Knock.Management.InAppFeedTemplate)
        indirect case pushTemplate(Knock.Management.PushTemplate)
        indirect case chatTemplate(Knock.Management.ChatTemplate)
        indirect case smsTemplate(Knock.Management.SmsTemplate)
        indirect case requestTemplate(Knock.Management.RequestTemplate)
        case other(JSON)
    }
}
