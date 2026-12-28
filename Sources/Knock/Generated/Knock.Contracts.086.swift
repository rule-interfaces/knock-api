public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1.Schedules.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction) async throws(Knock.Failure) -> Knock.BulkOperation
        }
    }
}

extension KnockContracts.API.V1.Schedules.Bulk.Create: HTTP.Interface {}

extension KnockContracts.API.V1.Schedules.Bulk.Create.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/schedules/bulk/create"
        HTTP.Body.json(KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.self)
    }
}

extension KnockContracts.API.V1.Schedules.Bulk.Create {
    public enum RequestValues {}
}

extension KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var schedules: [KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules]

        public init(schedules: [KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules]) {
            self.schedules = schedules
        }
    }
}

extension KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules.Actor {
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

extension KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules.Tenant {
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

extension KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules {
    public enum Actor: Hashable, Sendable, JSON.Coded {
        indirect case recipientRequest(Knock.RecipientRequest)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules {
    public enum Tenant: Hashable, Sendable, JSON.Coded {
        indirect case inlineTenantRequest(Knock.InlineTenantRequest)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedules: Hashable, Sendable, JSON.Coded {
        public var workflow: String
        public var actor: KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules.Actor?
        public var data: JSON?
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recipient: Knock.RecipientRequest?
        public var repeats: [Knock.ScheduleRepeatRule]?
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tenant: KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules.Tenant?

        public init(
            workflow: String,
            actor: KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules.Actor? = nil,
            data: JSON? = nil,
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recipient: Knock.RecipientRequest? = nil,
            repeats: [Knock.ScheduleRepeatRule]? = nil,
            scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tenant: KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules.Tenant? = nil
        ) {
            self.workflow = workflow
            self.actor = actor
            self.data = data
            self.endingAt = endingAt
            self.recipient = recipient
            self.repeats = repeats
            self.scheduledAt = scheduledAt
            self.tenant = tenant
        }
    }
}
