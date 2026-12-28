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

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WarehouseSyncs: WarehouseSyncs.Interface, Sendable {
        public protocol Interface {
            var run: KnockManagementContracts2.V1.WarehouseSyncs.Run { get }
            var settings: KnockManagementContracts2.V1.WarehouseSyncs.Settings { get }
            var retryDelivery: KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery { get }
            var runs: KnockManagementContracts2.V1.WarehouseSyncs.Runs { get }
            var validate: KnockManagementContracts2.V1.WarehouseSyncs.Validate { get }
            func list(_ query: KnockManagementContracts2.V1.WarehouseSyncs.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Reply.List
            func get(warehouseSyncKey: String, _ query: KnockManagementContracts2.V1.WarehouseSyncs.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.WarehouseSync
            func upsert(
                warehouseSyncKey: String,
                _ query: KnockManagementContracts2.V1.WarehouseSyncs.Request.UpsertQuery,
                _ request: KnockManagementContracts2.V1.WarehouseSyncs.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Reply.Upsert
            func archive(
                warehouseSyncKey: String,
                _ query: KnockManagementContracts2.V1.WarehouseSyncs.Request.ArchiveQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Reply.Archive
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs: HTTP.Interface {}

extension KnockManagementContracts2.V1.WarehouseSyncs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/warehouse_syncs"
        HTTP.Query.form(KnockManagementContracts2.V1.WarehouseSyncs.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/warehouse_syncs"
        \.warehouseSyncKey
        HTTP.Query.form(KnockManagementContracts2.V1.WarehouseSyncs.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/warehouse_syncs"
        \.warehouseSyncKey
        HTTP.Query.form(KnockManagementContracts2.V1.WarehouseSyncs.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.WarehouseSyncs.Request.Upsert.self)
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/warehouse_syncs"
        \.warehouseSyncKey
        HTTP.Query.form(KnockManagementContracts2.V1.WarehouseSyncs.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs {
    public enum Request {}
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var after: String?
        public var before: String?
        public var limit: Int64?
        public var hideUncommittedChanges: Bool?

        public init(environment: String? = nil, after: String? = nil, before: String? = nil, limit: Int64? = nil, hideUncommittedChanges: Bool? = nil) {
            self.environment = environment
            self.after = after
            self.before = before
            self.limit = limit
            self.hideUncommittedChanges = hideUncommittedChanges
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var hideUncommittedChanges: Bool?

        public init(environment: String? = nil, hideUncommittedChanges: Bool? = nil) {
            self.environment = environment
            self.hideUncommittedChanges = hideUncommittedChanges
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var commit: Bool?
        public var commitMessage: String?

        public init(environment: String? = nil, commit: Bool? = nil, commitMessage: String? = nil) {
            self.environment = environment
            self.commit = commit
            self.commitMessage = commitMessage
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var warehouseSync: Knock.Management.WarehouseSyncRequest

        public init(warehouseSync: Knock.Management.WarehouseSyncRequest) {
            self.warehouseSync = warehouseSync
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.WarehouseSync]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.WarehouseSync], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var warehouseSync: Knock.Management.WarehouseSync

        public init(warehouseSync: Knock.Management.WarehouseSync) {
            self.warehouseSync = warehouseSync
        }
    }
}

extension KnockManagementContracts2.V1.WarehouseSyncs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}
