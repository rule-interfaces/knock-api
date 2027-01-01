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
    public struct SigningKeys: SigningKeys.Interface, Sendable {
        public protocol Interface {
            func get(_ query: KnockManagementContracts2.V1.SigningKeys.Request.GetQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.SigningKeys.Reply.Get
            func create(
                _ query: KnockManagementContracts2.V1.SigningKeys.Request.CreateQuery,
                _ request: KnockManagementContracts2.V1.SigningKeys.Request.Create
            ) async throws(Knock.Management.Failure) -> Knock.Management.SigningKey
        }
    }
}

extension KnockManagementContracts2.V1.SigningKeys: HTTP.Interface {}

extension KnockManagementContracts2.V1.SigningKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/signing_keys"
        HTTP.Query.form(KnockManagementContracts2.V1.SigningKeys.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.SigningKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/signing_keys"
        HTTP.Query.form(KnockManagementContracts2.V1.SigningKeys.Request.CreateQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.SigningKeys.Request.Create.self)
    }
}

extension KnockManagementContracts2.V1.SigningKeys {
    public enum Request {}
}

extension KnockManagementContracts2.V1.SigningKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension KnockManagementContracts2.V1.SigningKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var environment: String

        public init(environment: String) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.SigningKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var publicKey: String?

        public init(publicKey: String? = nil) {
            self.publicKey = publicKey
        }
    }
}

extension KnockManagementContracts2.V1.SigningKeys {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.SigningKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.SigningKey]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.SigningKey], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
