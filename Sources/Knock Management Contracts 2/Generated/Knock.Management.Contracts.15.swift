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
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func list(
                warehouseSyncKey: String,
                _ query: KnockManagementContracts2.V1.WarehouseSyncs.Runs.Request.ListQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Runs.Reply.List
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Runs: HTTP.Interface {}

extension KnockManagementContracts2.V1.WarehouseSyncs.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/warehouse_syncs"
        \.warehouseSyncKey
        "runs"
        HTTP.Query.form(KnockManagementContracts2.V1.WarehouseSyncs.Runs.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Runs {
    public enum Request {}
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Runs {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.WarehouseSyncRun]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.WarehouseSyncRun], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
