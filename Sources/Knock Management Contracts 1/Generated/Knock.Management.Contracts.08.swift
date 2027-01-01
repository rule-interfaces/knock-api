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
    public struct Variables: Variables.Interface, Sendable {
        public protocol Interface {
            func get(key: String) async throws(Knock.Management.Failure) -> Knock.Management.Variable
            func upsert(key: String, _ request: KnockManagementContracts1.V1.Variables.Request.Upsert) async throws(Knock.Management.Failure) -> Knock.Management.Variable
            func delete(key: String, _ query: KnockManagementContracts1.V1.Variables.Request.DeleteQuery) async throws(Knock.Management.Failure)
            func list(_ query: KnockManagementContracts1.V1.Variables.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Variables.Reply.List
        }
    }
}

extension KnockManagementContracts1.V1.Variables: HTTP.Interface {}

extension KnockManagementContracts1.V1.Variables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/variables"
        \.key
    }
}

extension KnockManagementContracts1.V1.Variables.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/variables"
        \.key
        HTTP.Body.json(KnockManagementContracts1.V1.Variables.Request.Upsert.self)
    }
}

extension KnockManagementContracts1.V1.Variables.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/variables"
        \.key
        HTTP.Query.form(KnockManagementContracts1.V1.Variables.Request.DeleteQuery.self)
    }
}

extension KnockManagementContracts1.V1.Variables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/variables"
        HTTP.Query.form(KnockManagementContracts1.V1.Variables.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Variables {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Variables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var type: KnockManagementContracts1.V1.Variables.Request.Upsert.TypeValue
        public var description: String?
        public var environmentValues: [String: String?]?
        public var value: String?

        public init(type: KnockManagementContracts1.V1.Variables.Request.Upsert.TypeValue, description: String? = nil, environmentValues: [String: String?]? = nil, value: String? = nil) {
            self.type = type
            self.description = description
            self.environmentValues = environmentValues
            self.value = value
        }
    }
}

extension KnockManagementContracts1.V1.Variables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Variables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var type: KnockManagementContracts1.V1.Variables.Request.ListQuery.TypeValue?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(
            environment: String? = nil,
            branch: String? = nil,
            type: KnockManagementContracts1.V1.Variables.Request.ListQuery.TypeValue? = nil,
            after: String? = nil,
            before: String? = nil,
            limit: Int64? = nil
        ) {
            self.environment = environment
            self.branch = branch
            self.type = type
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts1.V1.Variables {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Variables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Variable]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Variable], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts1.V1.Variables.Request.Upsert.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "secret": .secret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .secret: "secret"
        case .other(let value): value
        }
    }
}

extension KnockManagementContracts1.V1.Variables.Request.Upsert {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case secret
        case other(String)
    }
}

extension KnockManagementContracts1.V1.Variables.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension KnockManagementContracts1.V1.Variables.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `public`
        case secret
    }
}
