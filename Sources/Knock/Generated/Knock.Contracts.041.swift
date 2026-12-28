import Coder_Macros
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
public import Knock_Types

extension KnockContracts.API.V1.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func list(collection: String, objectId: String, _ query: KnockContracts.API.V1.Objects.Subscriptions.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListSubscriptionsResponse
            func add(collection: String, objectId: String, _ request: KnockContracts.API.V1.Objects.Subscriptions.Request.Add) async throws(Knock.Failure) -> [Knock.Subscription]
            func delete(collection: String, objectId: String, _ request: KnockContracts.API.V1.Objects.Subscriptions.Request.Delete) async throws(Knock.Failure) -> [Knock.Subscription]
        }
    }
}

extension KnockContracts.API.V1.Objects.Subscriptions: HTTP.Interface {}

extension KnockContracts.API.V1.Objects.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/objects"
        \.collection
        \.objectId
        "subscriptions"
        HTTP.Query.form(KnockContracts.API.V1.Objects.Subscriptions.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Objects.Subscriptions.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/objects"
        \.collection
        \.objectId
        "subscriptions"
        HTTP.Body.json(KnockContracts.API.V1.Objects.Subscriptions.Request.Add.self)
    }
}

extension KnockContracts.API.V1.Objects.Subscriptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/objects"
        \.collection
        \.objectId
        "subscriptions"
        HTTP.Body.json(KnockContracts.API.V1.Objects.Subscriptions.Request.Delete.self)
    }
}

extension KnockContracts.API.V1.Objects.Subscriptions {
    public enum Request {}
}

extension KnockContracts.API.V1.Objects.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var mode: KnockContracts.API.V1.Objects.Subscriptions.Request.ListQuery.Mode?
        public var include: [String]?
        @Named("recipients[]")
        public var recipients: [Knock.RecipientReferenceForm]?
        @Named("objects[]")
        public var objects: [Knock.ObjectReferenceForm]?
        public var after: String?
        public var before: String?
        public var pageSize: Int64?

        public init(
            mode: KnockContracts.API.V1.Objects.Subscriptions.Request.ListQuery.Mode? = nil,
            include: [String]? = nil,
            recipients: [Knock.RecipientReferenceForm]? = nil,
            objects: [Knock.ObjectReferenceForm]? = nil,
            after: String? = nil,
            before: String? = nil,
            pageSize: Int64? = nil
        ) {
            self.mode = mode
            self.include = include
            self.recipients = recipients
            self.objects = objects
            self.after = after
            self.before = before
            self.pageSize = pageSize
        }
    }
}

extension KnockContracts.API.V1.Objects.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var recipients: [Knock.RecipientRequest]
        public var properties: JSON?

        public init(recipients: [Knock.RecipientRequest], properties: JSON? = nil) {
            self.recipients = recipients
            self.properties = properties
        }
    }
}

extension KnockContracts.API.V1.Objects.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var recipients: [Knock.RecipientReference]

        public init(recipients: [Knock.RecipientReference]) {
            self.recipients = recipients
        }
    }
}

extension KnockContracts.API.V1.Objects.Subscriptions.Request.ListQuery.Mode {
    public var description: String { rawValue }
}

extension KnockContracts.API.V1.Objects.Subscriptions.Request.ListQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recipient
        case object
    }
}
