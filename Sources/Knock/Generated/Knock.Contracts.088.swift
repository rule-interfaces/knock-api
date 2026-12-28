public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            var bulk: KnockContracts.API.V1.Schedules.Bulk { get }
            func list(_ query: KnockContracts.API.V1.Schedules.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListSchedulesResponse
            func create(_ request: KnockContracts.API.V1.Schedules.Request.Create) async throws(Knock.Failure) -> [Knock.Schedule]
            func update(_ request: KnockContracts.API.V1.Schedules.Request.Update) async throws(Knock.Failure) -> [Knock.Schedule]
            func delete(_ request: KnockContracts.API.V1.Schedules.Request.Delete) async throws(Knock.Failure) -> [Knock.Schedule]
        }
    }
}

extension KnockContracts.API.V1.Schedules: HTTP.Interface {}

extension KnockContracts.API.V1.Schedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/schedules"
        HTTP.Query.form(KnockContracts.API.V1.Schedules.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Schedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/schedules"
        HTTP.Body.json(KnockContracts.API.V1.Schedules.Request.Create.self)
    }
}

extension KnockContracts.API.V1.Schedules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/schedules"
        HTTP.Body.json(KnockContracts.API.V1.Schedules.Request.Update.self)
    }
}

extension KnockContracts.API.V1.Schedules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/schedules"
        HTTP.Body.json(KnockContracts.API.V1.Schedules.Request.Delete.self)
    }
}

extension KnockContracts.API.V1.Schedules {
    public enum Request {}
}

extension KnockContracts.API.V1.Schedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var workflow: String
        @Named("recipients[]")
        public var recipients: [Knock.RecipientReferenceForm]?
        public var tenant: String?
        public var after: String?
        public var before: String?
        public var pageSize: Int64?

        public init(workflow: String, recipients: [Knock.RecipientReferenceForm]? = nil, tenant: String? = nil, after: String? = nil, before: String? = nil, pageSize: Int64? = nil) {
            self.workflow = workflow
            self.recipients = recipients
            self.tenant = tenant
            self.after = after
            self.before = before
            self.pageSize = pageSize
        }
    }
}

extension KnockContracts.API.V1.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var recipients: [Knock.RecipientRequest]
        public var workflow: String
        public var actor: KnockContracts.API.V1.Schedules.Request.Create.Actor?
        public var data: JSON?
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var repeats: [Knock.ScheduleRepeatRule]?
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tenant: KnockContracts.API.V1.Schedules.Request.Create.Tenant?

        public init(
            recipients: [Knock.RecipientRequest],
            workflow: String,
            actor: KnockContracts.API.V1.Schedules.Request.Create.Actor? = nil,
            data: JSON? = nil,
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            repeats: [Knock.ScheduleRepeatRule]? = nil,
            scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tenant: KnockContracts.API.V1.Schedules.Request.Create.Tenant? = nil
        ) {
            self.recipients = recipients
            self.workflow = workflow
            self.actor = actor
            self.data = data
            self.endingAt = endingAt
            self.repeats = repeats
            self.scheduledAt = scheduledAt
            self.tenant = tenant
        }
    }
}

extension KnockContracts.API.V1.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var scheduleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var actor: KnockContracts.API.V1.Schedules.Request.Update.Actor?
        public var data: JSON?
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var repeats: [Knock.ScheduleRepeatRule]?
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tenant: KnockContracts.API.V1.Schedules.Request.Update.Tenant?

        public init(
            scheduleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            actor: KnockContracts.API.V1.Schedules.Request.Update.Actor? = nil,
            data: JSON? = nil,
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            repeats: [Knock.ScheduleRepeatRule]? = nil,
            scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tenant: KnockContracts.API.V1.Schedules.Request.Update.Tenant? = nil
        ) {
            self.scheduleIds = scheduleIds
            self.actor = actor
            self.data = data
            self.endingAt = endingAt
            self.repeats = repeats
            self.scheduledAt = scheduledAt
            self.tenant = tenant
        }
    }
}

extension KnockContracts.API.V1.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var scheduleIds: [String]

        public init(scheduleIds: [String]) {
            self.scheduleIds = scheduleIds
        }
    }
}

extension KnockContracts.API.V1.Schedules.Request.Create.Actor {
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

extension KnockContracts.API.V1.Schedules.Request.Create.Tenant {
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

extension KnockContracts.API.V1.Schedules.Request.Create {
    public enum Actor: Hashable, Sendable, JSON.Coded {
        indirect case recipientRequest(Knock.RecipientRequest)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Schedules.Request.Create {
    public enum Tenant: Hashable, Sendable, JSON.Coded {
        indirect case inlineTenantRequest(Knock.InlineTenantRequest)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Schedules.Request.Update.Actor {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isObject { return .recipientReference(try Knock.RecipientReference.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recipientReference(let value): try Knock.RecipientReference.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockContracts.API.V1.Schedules.Request.Update.Tenant {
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

extension KnockContracts.API.V1.Schedules.Request.Update {
    public enum Actor: Hashable, Sendable, JSON.Coded {
        indirect case recipientReference(Knock.RecipientReference)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Schedules.Request.Update {
    public enum Tenant: Hashable, Sendable, JSON.Coded {
        indirect case inlineTenantRequest(Knock.InlineTenantRequest)
        indirect case any(JSON)
        case other(JSON)
    }
}
