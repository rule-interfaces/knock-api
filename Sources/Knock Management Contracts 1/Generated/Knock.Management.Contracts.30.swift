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
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunctionQuery,
                _ request: KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> Knock.Management.PreviewPartialResponse
        }
    }
}

extension KnockManagementContracts1.V1.Partials.Preview: HTTP.Interface {}

extension KnockManagementContracts1.V1.Partials.Preview.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/partials/preview"
        HTTP.Query.form(KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts1.V1.Partials.Preview {
    public enum RequestValues {}
}

extension KnockManagementContracts1.V1.Partials.Preview.RequestValues {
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

extension KnockManagementContracts1.V1.Partials.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var partial: Knock.Management.PartialRequest
        public var data: JSON?
        public var layout: KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunction.Layout?

        public init(partial: Knock.Management.PartialRequest, data: JSON? = nil, layout: KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunction.Layout? = nil) {
            self.partial = partial
            self.data = data
            self.layout = layout
        }
    }
}

extension KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Layout: Hashable, Sendable, JSON.Coded {
        public var key: String?

        public init(key: String? = nil) {
            self.key = key
        }
    }
}
