public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Management_Types

extension KnockManagementContracts1.V1.Sources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(key: String, _ query: KnockManagementContracts1.V1.Sources.Events.Request.ListQuery) async throws(Knock.Management.Failure) -> Knock.Management.SourceEventsResponse
        }
    }
}

extension KnockManagementContracts1.V1.Sources.Events: HTTP.Interface {}

extension KnockManagementContracts1.V1.Sources.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sources"
        \.key
        "events"
        HTTP.Query.form(KnockManagementContracts1.V1.Sources.Events.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Sources.Events {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Sources.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}
