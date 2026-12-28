import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflows: Workflows.Interface, Sendable {
        public protocol Interface {
            func cancel(key: String, _ request: KnockContracts.API.V1.Workflows.Request.Cancel) async throws(Knock.Failure)
            func trigger(
                key: String,
                _ headers: KnockContracts.API.V1.Workflows.Request.TriggerHeaders,
                _ request: KnockContracts.API.V1.Workflows.Request.Trigger
            ) async throws(Knock.Failure) -> Knock.TriggerWorkflowResponse
        }
    }
}

extension KnockContracts.API.V1.Workflows: HTTP.Interface {}

extension KnockContracts.API.V1.Workflows.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workflows"
        \.key
        "cancel"
        HTTP.Body.json(KnockContracts.API.V1.Workflows.Request.Cancel.self)
    }
}

extension KnockContracts.API.V1.Workflows.Trigger: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workflows"
        \.key
        "trigger"
        HTTP.Header.record(KnockContracts.API.V1.Workflows.Request.TriggerHeaders.self)
        HTTP.Body.json(KnockContracts.API.V1.Workflows.Request.Trigger.self)
    }
}

extension KnockContracts.API.V1.Workflows {
    public enum Request {}
}

extension KnockContracts.API.V1.Workflows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var cancellationKey: String
        public var recipients: [Knock.RecipientReference]?

        public init(cancellationKey: String, recipients: [Knock.RecipientReference]? = nil) {
            self.cancellationKey = cancellationKey
            self.recipients = recipients
        }
    }
}

extension KnockContracts.API.V1.Workflows.Request {
    public struct TriggerHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension KnockContracts.API.V1.Workflows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public var recipients: [Knock.RecipientRequest]
        public var actor: KnockContracts.API.V1.Workflows.Request.Trigger.Actor?
        public var cancellationKey: String?
        public var data: JSON?
        public var settings: KnockContracts.API.V1.Workflows.Request.Trigger.Settings?
        public var tenant: KnockContracts.API.V1.Workflows.Request.Trigger.Tenant?

        public init(
            recipients: [Knock.RecipientRequest],
            actor: KnockContracts.API.V1.Workflows.Request.Trigger.Actor? = nil,
            cancellationKey: String? = nil,
            data: JSON? = nil,
            settings: KnockContracts.API.V1.Workflows.Request.Trigger.Settings? = nil,
            tenant: KnockContracts.API.V1.Workflows.Request.Trigger.Tenant? = nil
        ) {
            self.recipients = recipients
            self.actor = actor
            self.cancellationKey = cancellationKey
            self.data = data
            self.settings = settings
            self.tenant = tenant
        }
    }
}

extension KnockContracts.API.V1.Workflows.Request.TriggerHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension KnockContracts.API.V1.Workflows.Request.TriggerHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension KnockContracts.API.V1.Workflows.Request.Trigger.Actor {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isObject { return .recipientRequest(try Knock.RecipientRequest.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recipientRequest(let value): try Knock.RecipientRequest.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockContracts.API.V1.Workflows.Request.Trigger.Tenant {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isObject { return .inlineTenantRequest(try Knock.InlineTenantRequest.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inlineTenantRequest(let value): try Knock.InlineTenantRequest.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockContracts.API.V1.Workflows.Request.Trigger {
    public enum Actor: Hashable, Sendable, JSON.Coded {
        indirect case recipientRequest(Knock.RecipientRequest)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Workflows.Request.Trigger {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var sandboxMode: Bool?
        public var skipDelay: Bool?

        public init(sandboxMode: Bool? = nil, skipDelay: Bool? = nil) {
            self.sandboxMode = sandboxMode
            self.skipDelay = skipDelay
        }
    }
}

extension KnockContracts.API.V1.Workflows.Request.Trigger {
    public enum Tenant: Hashable, Sendable, JSON.Coded {
        indirect case inlineTenantRequest(Knock.InlineTenantRequest)
        indirect case any(JSON)
        case other(JSON)
    }
}
