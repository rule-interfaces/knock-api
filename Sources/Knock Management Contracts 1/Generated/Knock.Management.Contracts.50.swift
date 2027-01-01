public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts1.V1.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunctionQuery,
                _ request: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> Knock.Management.PreviewTemplateResponse
        }
    }
}

extension KnockManagementContracts1.V1.Templates.Preview: HTTP.Interface {}

extension KnockManagementContracts1.V1.Templates.Preview.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/templates/preview"
        HTTP.Query.form(KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts1.V1.Templates.Preview {
    public enum RequestValues {}
}

extension KnockManagementContracts1.V1.Templates.Preview.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts1.V1.Templates.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var channelType: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.ChannelType
        public var recipient: Knock.Management.RecipientReference
        public var template: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Template
        public var actor: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Actor?
        public var data: JSON?
        public var layout: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Layout?
        public var tenant: String?
        public var workflow: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Workflow?

        public init(
            channelType: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.ChannelType,
            recipient: Knock.Management.RecipientReference,
            template: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Template,
            actor: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Actor? = nil,
            data: JSON? = nil,
            layout: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Layout? = nil,
            tenant: String? = nil,
            workflow: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Workflow? = nil
        ) {
            self.channelType = channelType
            self.recipient = recipient
            self.template = template
            self.actor = actor
            self.data = data
            self.layout = layout
            self.tenant = tenant
            self.workflow = workflow
        }
    }
}

extension KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Actor {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .recipientReference(try Knock.Management.RecipientReference.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recipientReference(let value): try Knock.Management.RecipientReference.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.ChannelType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "sms": .sms
            case "push": .push
            case "chat": .chat
            case "in_app_feed": .inAppFeed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .sms: "sms"
        case .push: "push"
        case .chat: "chat"
        case .inAppFeed: "in_app_feed"
        case .other(let value): value
        }
    }
}

extension KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Template {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["subject", "settings"]) { return .emailTemplate(try Knock.Management.EmailTemplate.coder.parse(json: json)) }
                if json.isObject && Knock.Management.has(json, ["text_body", "settings"]) { return .pushTemplate(try Knock.Management.PushTemplate.coder.parse(json: json)) }
                if json.isObject && Knock.Management.has(json, ["text_body"]) { return .smsTemplate(try Knock.Management.SmsTemplate.coder.parse(json: json)) }
                if json.isObject && Knock.Management.has(json, ["markdown_body"]) { return .inAppFeedTemplate(try Knock.Management.InAppFeedTemplate.coder.parse(json: json)) }
                if json.isObject { return .chatTemplate(try Knock.Management.ChatTemplate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .emailTemplate(let value): try Knock.Management.EmailTemplate.coder.json(value)
                case .smsTemplate(let value): try Knock.Management.SmsTemplate.coder.json(value)
                case .pushTemplate(let value): try Knock.Management.PushTemplate.coder.json(value)
                case .chatTemplate(let value): try Knock.Management.ChatTemplate.coder.json(value)
                case .inAppFeedTemplate(let value): try Knock.Management.InAppFeedTemplate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction {
    public enum Actor: Hashable, Sendable, JSON.Coded {
        indirect case recipientReference(Knock.Management.RecipientReference)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction {
    public enum ChannelType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case sms
        case push
        case chat
        case inAppFeed
        case other(String)
    }
}

extension KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Layout: Hashable, Sendable, JSON.Coded {
        public var htmlContent: String?
        public var key: String?
        public var textContent: String?

        public init(htmlContent: String? = nil, key: String? = nil, textContent: String? = nil) {
            self.htmlContent = htmlContent
            self.key = key
            self.textContent = textContent
        }
    }
}

extension KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction {
    public enum Template: Hashable, Sendable, JSON.Coded {
        indirect case emailTemplate(Knock.Management.EmailTemplate)
        indirect case smsTemplate(Knock.Management.SmsTemplate)
        indirect case pushTemplate(Knock.Management.PushTemplate)
        indirect case chatTemplate(Knock.Management.ChatTemplate)
        indirect case inAppFeedTemplate(Knock.Management.InAppFeedTemplate)
        case other(JSON)
    }
}

extension KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflow: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var categories: [String]?
        public var commercial: Bool?
        public var overridePreferences: Bool?

        public init(key: String, categories: [String]? = nil, commercial: Bool? = nil, overridePreferences: Bool? = nil) {
            self.key = key
            self.categories = categories
            self.commercial = commercial
            self.overridePreferences = overridePreferences
        }
    }
}
