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
    public struct Warehouses: Warehouses.Interface, Sendable {
        public protocol Interface {
            var test: KnockManagementContracts2.V1.Warehouses.Test { get }
            func get(warehouseKey: String, _ query: KnockManagementContracts2.V1.Warehouses.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.Warehouse
            func upsert(
                warehouseKey: String,
                _ query: KnockManagementContracts2.V1.Warehouses.Request.UpsertQuery,
                _ request: KnockManagementContracts2.V1.Warehouses.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Warehouses.Reply.Upsert
            func archive(
                warehouseKey: String,
                _ query: KnockManagementContracts2.V1.Warehouses.Request.ArchiveQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Warehouses.Reply.Archive
            func list(_ query: KnockManagementContracts2.V1.Warehouses.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Warehouses.Reply.List
        }
    }
}

extension KnockManagementContracts2.V1.Warehouses: HTTP.Interface {}

extension KnockManagementContracts2.V1.Warehouses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/warehouses"
        \.warehouseKey
        HTTP.Query.form(KnockManagementContracts2.V1.Warehouses.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.Warehouses.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/warehouses"
        \.warehouseKey
        HTTP.Query.form(KnockManagementContracts2.V1.Warehouses.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.Warehouses.Request.Upsert.self)
    }
}

extension KnockManagementContracts2.V1.Warehouses.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/warehouses"
        \.warehouseKey
        HTTP.Query.form(KnockManagementContracts2.V1.Warehouses.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts2.V1.Warehouses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/warehouses"
        HTTP.Query.form(KnockManagementContracts2.V1.Warehouses.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.Warehouses {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Warehouses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Warehouses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Warehouses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var warehouse: Knock.Management.WarehouseRequest

        public init(warehouse: Knock.Management.WarehouseRequest) {
            self.warehouse = warehouse
        }
    }
}

extension KnockManagementContracts2.V1.Warehouses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Warehouses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(environment: String? = nil, after: String? = nil, before: String? = nil, limit: Int64? = nil) {
            self.environment = environment
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts2.V1.Warehouses {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Warehouses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var warehouse: Knock.Management.Warehouse

        public init(warehouse: Knock.Management.Warehouse) {
            self.warehouse = warehouse
        }
    }
}

extension KnockManagementContracts2.V1.Warehouses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}

extension KnockManagementContracts2.V1.Warehouses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Warehouse]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Warehouse], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
