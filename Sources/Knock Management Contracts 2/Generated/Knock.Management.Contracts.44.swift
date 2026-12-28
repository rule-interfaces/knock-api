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
    public struct Branches: Branches.Interface, Sendable {
        public protocol Interface {
            var rebase: KnockManagementContracts2.V1.Branches.Rebase { get }
            func list(_ query: KnockManagementContracts2.V1.Branches.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Branches.Reply.List
            func get(branchSlug: String, _ query: KnockManagementContracts2.V1.Branches.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.Branch
            func update(branchSlug: String, _ query: KnockManagementContracts2.V1.Branches.Request.UpdateQuery) async throws(Knock.Management.Failure) -> Knock.Management.Branch
            func delete(branchSlug: String, _ query: KnockManagementContracts2.V1.Branches.Request.DeleteQuery) async throws(Knock.Management.Failure)
        }
    }
}

extension KnockManagementContracts2.V1.Branches: HTTP.Interface {}

extension KnockManagementContracts2.V1.Branches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/branches"
        HTTP.Query.form(KnockManagementContracts2.V1.Branches.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.Branches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/branches"
        \.branchSlug
        HTTP.Query.form(KnockManagementContracts2.V1.Branches.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.Branches.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/branches"
        \.branchSlug
        HTTP.Query.form(KnockManagementContracts2.V1.Branches.Request.UpdateQuery.self)
    }
}

extension KnockManagementContracts2.V1.Branches.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/branches"
        \.branchSlug
        HTTP.Query.form(KnockManagementContracts2.V1.Branches.Request.DeleteQuery.self)
    }
}

extension KnockManagementContracts2.V1.Branches {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Branches.Request {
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

extension KnockManagementContracts2.V1.Branches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Branches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Branches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Branches {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Branches.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Branch]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Branch], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
