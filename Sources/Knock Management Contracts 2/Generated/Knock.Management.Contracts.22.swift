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
public import Knock_Management_Types

extension KnockManagementContracts2.V1.ReusableRequests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discard: Discard.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                reusableRequestKey: String,
                _ query: KnockManagementContracts2.V1.ReusableRequests.Discard.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ReusableRequests.Discard.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Discard: HTTP.Interface {}

extension KnockManagementContracts2.V1.ReusableRequests.Discard.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reusable_requests"
        \.reusableRequestKey
        "discard"
        HTTP.Query.form(KnockManagementContracts2.V1.ReusableRequests.Discard.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Discard {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.ReusableRequests.Discard.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Discard {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.ReusableRequests.Discard.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var reusableRequest: Knock.Management.ReusableRequest

        public init(reusableRequest: Knock.Management.ReusableRequest) {
            self.reusableRequest = reusableRequest
        }
    }
}
