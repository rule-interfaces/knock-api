public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: KnockManagementContracts2.V1.Webhooks.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Webhooks.Reply.List
            func create(
                _ query: KnockManagementContracts2.V1.Webhooks.Request.CreateQuery,
                _ request: KnockManagementContracts2.V1.Webhooks.Request.Create
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Webhooks.Reply.Create
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: KnockManagementContracts2.V1.Webhooks.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.Webhook
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: KnockManagementContracts2.V1.Webhooks.Request.UpdateQuery,
                _ request: KnockManagementContracts2.V1.Webhooks.Request.Update
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Webhooks.Reply.Update
            func archive(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: KnockManagementContracts2.V1.Webhooks.Request.ArchiveQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Webhooks.Reply.Archive
        }
    }
}

extension KnockManagementContracts2.V1.Webhooks: HTTP.Interface {}

extension KnockManagementContracts2.V1.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webhooks"
        HTTP.Query.form(KnockManagementContracts2.V1.Webhooks.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webhooks"
        HTTP.Query.form(KnockManagementContracts2.V1.Webhooks.Request.CreateQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.Webhooks.Request.Create.self)
    }
}

extension KnockManagementContracts2.V1.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(KnockManagementContracts2.V1.Webhooks.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(KnockManagementContracts2.V1.Webhooks.Request.UpdateQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.Webhooks.Request.Update.self)
    }
}

extension KnockManagementContracts2.V1.Webhooks.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(KnockManagementContracts2.V1.Webhooks.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts2.V1.Webhooks {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var eventType: String?
        public var active: Bool?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(environment: String? = nil, eventType: String? = nil, active: Bool? = nil, after: String? = nil, before: String? = nil, limit: Int64? = nil) {
            self.environment = environment
            self.eventType = eventType
            self.active = active
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts2.V1.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var webhook: Knock.Management.WebhookRequest

        public init(webhook: Knock.Management.WebhookRequest) {
            self.webhook = webhook
        }
    }
}

extension KnockManagementContracts2.V1.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var webhook: Knock.Management.WebhookRequest

        public init(webhook: Knock.Management.WebhookRequest) {
            self.webhook = webhook
        }
    }
}

extension KnockManagementContracts2.V1.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Webhooks {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Webhook]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Webhook], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var webhook: Knock.Management.Webhook

        public init(webhook: Knock.Management.Webhook) {
            self.webhook = webhook
        }
    }
}

extension KnockManagementContracts2.V1.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var webhook: Knock.Management.Webhook

        public init(webhook: Knock.Management.Webhook) {
            self.webhook = webhook
        }
    }
}

extension KnockManagementContracts2.V1.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}
