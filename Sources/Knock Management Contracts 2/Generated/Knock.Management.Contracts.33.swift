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
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            var exchange: KnockManagementContracts2.V1.ApiKeys.Exchange { get }
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: KnockManagementContracts2.V1.ApiKeys.Request.DeleteQuery) async throws(Knock.Management.Failure)
            func get(_ query: KnockManagementContracts2.V1.ApiKeys.Request.GetQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ApiKeys.Reply.Get
            func create(
                _ query: KnockManagementContracts2.V1.ApiKeys.Request.CreateQuery,
                _ request: KnockManagementContracts2.V1.ApiKeys.Request.Create
            ) async throws(Knock.Management.Failure) -> Knock.Management.ApiKey
        }
    }
}

extension KnockManagementContracts2.V1.ApiKeys: HTTP.Interface {}

extension KnockManagementContracts2.V1.ApiKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/api_keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(KnockManagementContracts2.V1.ApiKeys.Request.DeleteQuery.self)
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/api_keys"
        HTTP.Query.form(KnockManagementContracts2.V1.ApiKeys.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/api_keys"
        HTTP.Query.form(KnockManagementContracts2.V1.ApiKeys.Request.CreateQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.ApiKeys.Request.Create.self)
    }
}

extension KnockManagementContracts2.V1.ApiKeys {
    public enum Request {}
}

extension KnockManagementContracts2.V1.ApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var type: KnockManagementContracts2.V1.ApiKeys.Request.GetQuery.TypeValue?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(environment: String? = nil, type: KnockManagementContracts2.V1.ApiKeys.Request.GetQuery.TypeValue? = nil, after: String? = nil, before: String? = nil, limit: Int64? = nil) {
            self.environment = environment
            self.type = type
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: KnockManagementContracts2.V1.ApiKeys.Request.Create.TypeValue

        public init(name: String, type: KnockManagementContracts2.V1.ApiKeys.Request.Create.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension KnockManagementContracts2.V1.ApiKeys {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.ApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.ApiKey]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.ApiKey], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.ApiKeys.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case secret
        case `public`
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "secret": .secret
            case "public": .`public`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .secret: "secret"
        case .`public`: "public"
        case .other(let value): value
        }
    }
}

extension KnockManagementContracts2.V1.ApiKeys.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case secret
        case `public`
        case other(String)
    }
}
