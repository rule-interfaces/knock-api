public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Types

extension KnockContracts.API.V1.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            func list(collection: String, objectId: String, _ query: KnockContracts.API.V1.Objects.Schedules.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListSchedulesResponse
        }
    }
}

extension KnockContracts.API.V1.Objects.Schedules: HTTP.Interface {}

extension KnockContracts.API.V1.Objects.Schedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/objects"
        \.collection
        \.objectId
        "schedules"
        HTTP.Query.form(KnockContracts.API.V1.Objects.Schedules.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Objects.Schedules {
    public enum Request {}
}

extension KnockContracts.API.V1.Objects.Schedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var tenant: String?
        public var workflow: String?
        public var after: String?
        public var before: String?
        public var pageSize: Int64?

        public init(tenant: String? = nil, workflow: String? = nil, after: String? = nil, before: String? = nil, pageSize: Int64? = nil) {
            self.tenant = tenant
            self.workflow = workflow
            self.after = after
            self.before = before
            self.pageSize = pageSize
        }
    }
}
