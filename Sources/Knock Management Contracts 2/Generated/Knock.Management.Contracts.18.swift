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
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                reusableRequestKey: String,
                _ query: KnockManagementContracts2.V1.ReusableRequests.Validate.RequestValues.CallAsFunctionQuery,
                _ request: KnockManagementContracts2.V1.ReusableRequests.Validate.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ReusableRequests.Validate.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Validate: HTTP.Interface {}

extension KnockManagementContracts2.V1.ReusableRequests.Validate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reusable_requests"
        \.reusableRequestKey
        "validate"
        HTTP.Query.form(KnockManagementContracts2.V1.ReusableRequests.Validate.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.ReusableRequests.Validate.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Validate {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.ReusableRequests.Validate.RequestValues {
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

extension KnockManagementContracts2.V1.ReusableRequests.Validate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var reusableRequest: Knock.Management.ReusableRequestRequest

        public init(reusableRequest: Knock.Management.ReusableRequestRequest) {
            self.reusableRequest = reusableRequest
        }
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Validate {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.ReusableRequests.Validate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var reusableRequest: Knock.Management.ReusableRequest

        public init(reusableRequest: Knock.Management.ReusableRequest) {
            self.reusableRequest = reusableRequest
        }
    }
}
