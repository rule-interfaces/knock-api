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

extension KnockManagementContracts2.V1.Schemas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                itemType: String,
                _ query: KnockManagementContracts2.V1.Schemas.Validate.RequestValues.CallAsFunctionQuery,
                _ request: KnockManagementContracts2.V1.Schemas.Validate.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> Knock.Management.ValidateItemSchemaResponse
        }
    }
}

extension KnockManagementContracts2.V1.Schemas.Validate: HTTP.Interface {}

extension KnockManagementContracts2.V1.Schemas.Validate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/schemas"
        \.itemType
        "validate"
        HTTP.Query.form(KnockManagementContracts2.V1.Schemas.Validate.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.Schemas.Validate.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts2.V1.Schemas.Validate {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.Schemas.Validate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var collection: String?
        public var environment: String?
        public var branch: String?

        public init(collection: String? = nil, environment: String? = nil, branch: String? = nil) {
            self.collection = collection
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts2.V1.Schemas.Validate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var schema: Knock.Management.ItemSchemaRequest

        public init(schema: Knock.Management.ItemSchemaRequest) {
            self.schema = schema
        }
    }
}
