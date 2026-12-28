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

extension KnockManagementContracts2.V1.Branches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rebase: Rebase.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                branchSlug: String,
                _ query: KnockManagementContracts2.V1.Branches.Rebase.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Management.Failure) -> Knock.Management.Branch
        }
    }
}

extension KnockManagementContracts2.V1.Branches.Rebase: HTTP.Interface {}

extension KnockManagementContracts2.V1.Branches.Rebase.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/branches"
        \.branchSlug
        "rebase"
        HTTP.Query.form(KnockManagementContracts2.V1.Branches.Rebase.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockManagementContracts2.V1.Branches.Rebase {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.Branches.Rebase.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}
