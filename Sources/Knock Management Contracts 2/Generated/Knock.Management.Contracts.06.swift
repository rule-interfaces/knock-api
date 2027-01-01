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
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func update(
                warehouseSyncKey: String,
                _ query: KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request.UpdateQuery,
                _ request: KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request.Update
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Settings.Reply.Update
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Settings: HTTP.Interface {}

extension KnockManagementContracts2.V1.WarehouseSyncs.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/warehouse_syncs"
        \.warehouseSyncKey
        "settings"
        HTTP.Query.form(KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request.UpdateQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request.Update.self)
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Settings {
    public enum Request {}
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var frequencyMinutes: Int64?

        public init(enabled: Bool? = nil, frequencyMinutes: Int64? = nil) {
            self.enabled = enabled
            self.frequencyMinutes = frequencyMinutes
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Settings {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var warehouseSync: Knock.Management.WarehouseSync

        public init(warehouseSync: Knock.Management.WarehouseSync) {
            self.warehouseSync = warehouseSync
        }
    }
}
