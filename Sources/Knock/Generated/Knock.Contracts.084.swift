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
public import Knock_Types

extension KnockContracts.API.V1.Audiences {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(key: String, _ query: KnockContracts.API.V1.Audiences.Members.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListAudienceMembersResponse
            func add(key: String, _ query: KnockContracts.API.V1.Audiences.Members.Request.AddQuery, _ request: KnockContracts.API.V1.Audiences.Members.Request.Add) async throws(Knock.Failure)
            func remove(key: String, _ request: KnockContracts.API.V1.Audiences.Members.Request.Remove) async throws(Knock.Failure)
        }
    }
}

extension KnockContracts.API.V1.Audiences.Members: HTTP.Interface {}

extension KnockContracts.API.V1.Audiences.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/audiences"
        \.key
        "members"
        HTTP.Query.form(KnockContracts.API.V1.Audiences.Members.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Audiences.Members.Add: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audiences"
        \.key
        "members"
        HTTP.Query.form(KnockContracts.API.V1.Audiences.Members.Request.AddQuery.self)
        HTTP.Body.json(KnockContracts.API.V1.Audiences.Members.Request.Add.self)
    }
}

extension KnockContracts.API.V1.Audiences.Members.Remove: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/audiences"
        \.key
        "members"
        HTTP.Body.json(KnockContracts.API.V1.Audiences.Members.Request.Remove.self)
    }
}

extension KnockContracts.API.V1.Audiences.Members {
    public enum Request {}
}

extension KnockContracts.API.V1.Audiences.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var pageSize: Int64?

        public init(after: String? = nil, before: String? = nil, pageSize: Int64? = nil) {
            self.after = after
            self.before = before
            self.pageSize = pageSize
        }
    }
}

extension KnockContracts.API.V1.Audiences.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddQuery: Hashable, Sendable, Form.Coded {
        public var createAudience: Bool?

        public init(createAudience: Bool? = nil) {
            self.createAudience = createAudience
        }
    }
}

extension KnockContracts.API.V1.Audiences.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var members: [Knock.AudienceMemberRequest]

        public init(members: [Knock.AudienceMemberRequest]) {
            self.members = members
        }
    }
}

extension KnockContracts.API.V1.Audiences.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public var members: [Knock.AudienceMemberRequest]

        public init(members: [Knock.AudienceMemberRequest]) {
            self.members = members
        }
    }
}
