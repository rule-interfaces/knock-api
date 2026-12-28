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

extension KnockManagementContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environments: Environments.Interface, Sendable {
        public protocol Interface {
            var defaults: KnockManagementContracts1.V1.Environments.Defaults { get }
            func list(_ query: KnockManagementContracts1.V1.Environments.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Environments.Reply.List
            func create(_ request: KnockManagementContracts1.V1.Environments.Request.Create) async throws(Knock.Management.Failure) -> Knock.Management.Environment
            func get(environmentSlug: String) async throws(Knock.Management.Failure) -> Knock.Management.Environment
            func update(environmentSlug: String, _ request: KnockManagementContracts1.V1.Environments.Request.Update) async throws(Knock.Management.Failure) -> Knock.Management.Environment
            func delete(environmentSlug: String) async throws(Knock.Management.Failure)
        }
    }
}

extension KnockManagementContracts1.V1.Environments: HTTP.Interface {}

extension KnockManagementContracts1.V1.Environments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/environments"
        HTTP.Query.form(KnockManagementContracts1.V1.Environments.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Environments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/environments"
        HTTP.Body.json(KnockManagementContracts1.V1.Environments.Request.Create.self)
    }
}

extension KnockManagementContracts1.V1.Environments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/environments"
        \.environmentSlug
    }
}

extension KnockManagementContracts1.V1.Environments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/environments"
        \.environmentSlug
        HTTP.Body.json(KnockManagementContracts1.V1.Environments.Request.Update.self)
    }
}

extension KnockManagementContracts1.V1.Environments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/environments"
        \.environmentSlug
    }
}

extension KnockManagementContracts1.V1.Environments {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Environments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(after: String? = nil, before: String? = nil, limit: Int64? = nil) {
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts1.V1.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var hidePiiData: Bool?
        public var labelColor: String?
        public var precedingEnvironment: String?

        public init(name: String, hidePiiData: Bool? = nil, labelColor: String? = nil, precedingEnvironment: String? = nil) {
            self.name = name
            self.hidePiiData = hidePiiData
            self.labelColor = labelColor
            self.precedingEnvironment = precedingEnvironment
        }
    }
}

extension KnockManagementContracts1.V1.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var hidePiiData: Bool?
        public var labelColor: String?
        public var name: String?

        public init(hidePiiData: Bool? = nil, labelColor: String? = nil, name: String? = nil) {
            self.hidePiiData = hidePiiData
            self.labelColor = labelColor
            self.name = name
        }
    }
}

extension KnockManagementContracts1.V1.Environments {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Environments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Environment]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Environment], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
