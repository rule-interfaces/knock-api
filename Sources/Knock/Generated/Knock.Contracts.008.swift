import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Types

extension KnockContracts.API.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, _ query: KnockContracts.API.V1.Users.Subscriptions.Request.ListQuery) async throws(Knock.Failure) -> Knock.ListSubscriptionsResponse
        }
    }
}

extension KnockContracts.API.V1.Users.Subscriptions: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "subscriptions"
        HTTP.Query.form(KnockContracts.API.V1.Users.Subscriptions.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Users.Subscriptions {
    public enum Request {}
}

extension KnockContracts.API.V1.Users.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var include: [String]?
        @Named("objects[]")
        public var objects: [Knock.RecipientReferenceForm]?
        public var after: String?
        public var before: String?
        public var pageSize: Int64?

        public init(include: [String]? = nil, objects: [Knock.RecipientReferenceForm]? = nil, after: String? = nil, before: String? = nil, pageSize: Int64? = nil) {
            self.include = include
            self.objects = objects
            self.after = after
            self.before = before
            self.pageSize = pageSize
        }
    }
}
