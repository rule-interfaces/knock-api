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

extension KnockManagementContracts2.V1.Audiences {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                audienceKey: String,
                _ query: KnockManagementContracts2.V1.Audiences.Validate.RequestValues.CallAsFunctionQuery,
                _ request: KnockManagementContracts2.V1.Audiences.Validate.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Audiences.Validate.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts2.V1.Audiences.Validate: HTTP.Interface {}

extension KnockManagementContracts2.V1.Audiences.Validate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/audiences"
        \.audienceKey
        "validate"
        HTTP.Query.form(KnockManagementContracts2.V1.Audiences.Validate.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.Audiences.Validate.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts2.V1.Audiences.Validate {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.Audiences.Validate.RequestValues {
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

extension KnockManagementContracts2.V1.Audiences.Validate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var audience: Knock.Management.AudienceRequest

        public init(audience: Knock.Management.AudienceRequest) {
            self.audience = audience
        }
    }
}

extension KnockManagementContracts2.V1.Audiences.Validate {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Audiences.Validate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var audience: Knock.Management.Audience

        public init(audience: Knock.Management.Audience) {
            self.audience = audience
        }
    }
}
