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

extension KnockManagementContracts2.V1.Warehouses {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                warehouseKey: String,
                _ query: KnockManagementContracts2.V1.Warehouses.Test.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Warehouses.Test.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts2.V1.Warehouses.Test: HTTP.Interface {}

extension KnockManagementContracts2.V1.Warehouses.Test.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/warehouses"
        \.warehouseKey
        "test"
        HTTP.Query.form(KnockManagementContracts2.V1.Warehouses.Test.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockManagementContracts2.V1.Warehouses.Test {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.Warehouses.Test.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Warehouses.Test {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Warehouses.Test.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var warehouse: Knock.Management.Warehouse

        public init(warehouse: Knock.Management.Warehouse) {
            self.warehouse = warehouse
        }
    }
}
