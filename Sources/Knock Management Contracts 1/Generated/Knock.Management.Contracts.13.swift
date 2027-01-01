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

extension KnockManagementContracts1.V1.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unarchive: Unarchive.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                workflowKey: String,
                _ query: KnockManagementContracts1.V1.Workflows.Unarchive.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Unarchive.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts1.V1.Workflows.Unarchive: HTTP.Interface {}

extension KnockManagementContracts1.V1.Workflows.Unarchive.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/workflows"
        \.workflowKey
        "unarchive"
        HTTP.Query.form(KnockManagementContracts1.V1.Workflows.Unarchive.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockManagementContracts1.V1.Workflows.Unarchive {
    public enum RequestValues {}
}

extension KnockManagementContracts1.V1.Workflows.Unarchive.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Workflows.Unarchive {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Workflows.Unarchive.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var workflow: Knock.Management.Workflow

        public init(workflow: Knock.Management.Workflow) {
            self.workflow = workflow
        }
    }
}
