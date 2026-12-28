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
    public struct Notify: Notify.Interface, Sendable {
        public protocol Interface {
            var cancel: KnockContracts.API.V1.Notify.Cancel { get }
            func create(_ headers: KnockContracts.API.V1.Notify.Request.CreateHeaders, _ request: KnockContracts.API.V1.Notify.Request.Create) async throws(Knock.Failure) -> Knock.NotifyResponse
        }
    }
}

extension KnockContracts.API.V1.Notify: HTTP.Interface {}

extension KnockContracts.API.V1.Notify.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/notify"
        HTTP.Header.record(KnockContracts.API.V1.Notify.Request.CreateHeaders.self)
        HTTP.Body.json(KnockContracts.API.V1.Notify.Request.Create.self)
    }
}

extension KnockContracts.API.V1.Notify {
    public enum Request {}
}

extension KnockContracts.API.V1.Notify.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension KnockContracts.API.V1.Notify.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actor: Knock.RecipientReference
        public var name: String
        public var recipients: [Knock.RecipientReference]
        public var cancellationKey: String?
        public var data: JSON?

        public init(actor: Knock.RecipientReference, name: String, recipients: [Knock.RecipientReference], cancellationKey: String? = nil, data: JSON? = nil) {
            self.actor = actor
            self.name = name
            self.recipients = recipients
            self.cancellationKey = cancellationKey
            self.data = data
        }
    }
}

extension KnockContracts.API.V1.Notify.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension KnockContracts.API.V1.Notify.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
