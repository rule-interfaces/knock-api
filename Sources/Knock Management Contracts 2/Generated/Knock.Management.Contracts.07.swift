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

extension KnockManagementContracts2.V1.WarehouseSyncs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetryDelivery: RetryDelivery.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                warehouseSyncKey: String,
                _ query: KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery: HTTP.Interface {}

extension KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/warehouse_syncs"
        \.warehouseSyncKey
        "retry_delivery"
        HTTP.Query.form(KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var warehouseSync: Knock.Management.WarehouseSync

        public init(warehouseSync: Knock.Management.WarehouseSync) {
            self.warehouseSync = warehouseSync
        }
    }
}
