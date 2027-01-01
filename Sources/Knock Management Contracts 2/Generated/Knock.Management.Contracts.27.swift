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
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            var validate: KnockManagementContracts2.V1.Schemas.Validate { get }
            func list(_ query: KnockManagementContracts2.V1.Schemas.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Schemas.Reply.List
            func get(itemType: String, _ query: KnockManagementContracts2.V1.Schemas.Request.GetQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Schemas.Reply.Get
            func upsert(
                itemType: String,
                _ query: KnockManagementContracts2.V1.Schemas.Request.UpsertQuery,
                _ request: KnockManagementContracts2.V1.Schemas.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Schemas.Reply.Upsert
        }
    }
}

extension KnockManagementContracts2.V1.Schemas: HTTP.Interface {}

extension KnockManagementContracts2.V1.Schemas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/schemas"
        HTTP.Query.form(KnockManagementContracts2.V1.Schemas.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.Schemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/schemas"
        \.itemType
        HTTP.Query.form(KnockManagementContracts2.V1.Schemas.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.Schemas.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/schemas"
        \.itemType
        HTTP.Query.form(KnockManagementContracts2.V1.Schemas.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.Schemas.Request.Upsert.self)
    }
}

extension KnockManagementContracts2.V1.Schemas {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var itemType: String?
        public var environment: String?
        public var branch: String?

        public init(itemType: String? = nil, environment: String? = nil, branch: String? = nil) {
            self.itemType = itemType
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts2.V1.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension KnockManagementContracts2.V1.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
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

extension KnockManagementContracts2.V1.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var schema: Knock.Management.ItemSchemaRequest

        public init(schema: Knock.Management.ItemSchemaRequest) {
            self.schema = schema
        }
    }
}

extension KnockManagementContracts2.V1.Schemas {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Schemas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.ItemSchema]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.ItemSchema], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.Schemas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var schema: Knock.Management.ItemSchema

        public init(schema: Knock.Management.ItemSchema) {
            self.schema = schema
        }
    }
}

extension KnockManagementContracts2.V1.Schemas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var schema: Knock.Management.ItemSchema

        public init(schema: Knock.Management.ItemSchema) {
            self.schema = schema
        }
    }
}
