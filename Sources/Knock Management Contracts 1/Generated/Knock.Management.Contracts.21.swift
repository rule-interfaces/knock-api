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

extension KnockManagementContracts1.V1.Partials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unarchive: Unarchive.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                partialKey: String,
                _ query: KnockManagementContracts1.V1.Partials.Unarchive.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Partials.Unarchive.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts1.V1.Partials.Unarchive: HTTP.Interface {}

extension KnockManagementContracts1.V1.Partials.Unarchive.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/partials"
        \.partialKey
        "unarchive"
        HTTP.Query.form(KnockManagementContracts1.V1.Partials.Unarchive.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockManagementContracts1.V1.Partials.Unarchive {
    public enum RequestValues {}
}

extension KnockManagementContracts1.V1.Partials.Unarchive.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Partials.Unarchive {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Partials.Unarchive.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var partial: Knock.Management.Partial

        public init(partial: Knock.Management.Partial) {
            self.partial = partial
        }
    }
}
