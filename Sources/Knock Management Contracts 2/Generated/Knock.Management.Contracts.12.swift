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
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var verify: KnockManagementContracts2.V1.Domains.Verify { get }
            func get(_ query: KnockManagementContracts2.V1.Domains.Request.GetQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Domains.Reply.GetQuery
            func get(hostname: String) async throws(Knock.Management.Failure) -> Knock.Management.Domain
            func replace(hostname: String, _ request: KnockManagementContracts2.V1.Domains.Request.Replace) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Domains.Reply.Replace
            func delete(hostname: String) async throws(Knock.Management.Failure) -> JSON
        }
    }
}

extension KnockManagementContracts2.V1.Domains: HTTP.Interface {}

extension KnockManagementContracts2.V1.Domains.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/domains"
        HTTP.Query.form(KnockManagementContracts2.V1.Domains.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.Domains.GetHostname: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/domains"
        \.hostname
    }
}

extension KnockManagementContracts2.V1.Domains.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/domains"
        \.hostname
        HTTP.Body.json(KnockManagementContracts2.V1.Domains.Request.Replace.self)
    }
}

extension KnockManagementContracts2.V1.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/domains"
        \.hostname
    }
}

extension KnockManagementContracts2.V1.Domains {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var type: KnockManagementContracts2.V1.Domains.Request.GetQuery.TypeValue?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(type: KnockManagementContracts2.V1.Domains.Request.GetQuery.TypeValue? = nil, after: String? = nil, before: String? = nil, limit: Int64? = nil) {
            self.type = type
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts2.V1.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var domain: Knock.Management.DomainRequest

        public init(domain: Knock.Management.DomainRequest) {
            self.domain = domain
        }
    }
}

extension KnockManagementContracts2.V1.Domains {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Domain]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Domain], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var domain: Knock.Management.Domain

        public init(domain: Knock.Management.Domain) {
            self.domain = domain
        }
    }
}

extension KnockManagementContracts2.V1.Domains.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.Domains.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case preferenceCenter = "preference_center"
        case trackingLink = "tracking_link"
    }
}
