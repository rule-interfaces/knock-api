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

extension KnockManagementContracts1.V1.Commits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revert: Revert.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                id: String,
                _ query: KnockManagementContracts1.V1.Commits.Revert.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Commits.Revert.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts1.V1.Commits.Revert: HTTP.Interface {}

extension KnockManagementContracts1.V1.Commits.Revert.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/commits"
        \.id
        "revert"
        HTTP.Query.form(KnockManagementContracts1.V1.Commits.Revert.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockManagementContracts1.V1.Commits.Revert {
    public enum RequestValues {}
}

extension KnockManagementContracts1.V1.Commits.Revert.RequestValues {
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

extension KnockManagementContracts1.V1.Commits.Revert {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Commits.Revert.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var commit: Knock.Management.Commit

        public init(commit: Knock.Management.Commit) {
            self.commit = commit
        }
    }
}
