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
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(key: String, _ query: KnockManagementContracts1.V1.Sources.Status.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.SourceStatusResponse
        }
    }
}

extension KnockManagementContracts1.V1.Sources.Status: HTTP.Interface {}

extension KnockManagementContracts1.V1.Sources.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sources"
        \.key
        "status"
        HTTP.Query.form(KnockManagementContracts1.V1.Sources.Status.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.Sources.Status {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Sources.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}
