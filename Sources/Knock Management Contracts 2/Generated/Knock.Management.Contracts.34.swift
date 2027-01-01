public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Knock.Management.Failure) -> Knock.Management.Member
            func remove(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Knock.Management.Failure)
            func list(_ query: KnockManagementContracts2.V1.Members.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Members.Reply.List
        }
    }
}

extension KnockManagementContracts2.V1.Members: HTTP.Interface {}

extension KnockManagementContracts2.V1.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/members"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension KnockManagementContracts2.V1.Members.Remove: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/members"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension KnockManagementContracts2.V1.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/members"
        HTTP.Query.form(KnockManagementContracts2.V1.Members.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.Members {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var role: String?
        public var email: String?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(role: String? = nil, email: String? = nil, after: String? = nil, before: String? = nil, limit: Int64? = nil) {
            self.role = role
            self.email = email
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts2.V1.Members {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Member]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Member], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
