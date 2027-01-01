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

extension KnockManagementContracts1.V1.Broadcasts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            func get(broadcastKey: String, _ query: KnockManagementContracts1.V1.Broadcasts.Analytics.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.BroadcastAnalytics
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Analytics: HTTP.Interface {}

extension KnockManagementContracts1.V1.Broadcasts.Analytics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/broadcasts"
        \.broadcastKey
        "analytics"
        HTTP.Query.form(KnockManagementContracts1.V1.Broadcasts.Analytics.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Analytics {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Broadcasts.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}
