public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiLogs: ApiLogs.Interface, Sendable {
        public protocol Interface {
            func get(requestId: String, _ query: KnockManagementContracts2.V1.ApiLogs.Request.GetRequestIdQuery) async throws(Knock.Management.Failure) -> Knock.Management.ApiLog
            func get(_ query: KnockManagementContracts2.V1.ApiLogs.Request.GetQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ApiLogs.Reply.GetQuery
        }
    }
}

extension KnockManagementContracts2.V1.ApiLogs: HTTP.Interface {}

extension KnockManagementContracts2.V1.ApiLogs.GetRequestId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/api_logs"
        \.requestId
        HTTP.Query.form(KnockManagementContracts2.V1.ApiLogs.Request.GetRequestIdQuery.self)
    }
}

extension KnockManagementContracts2.V1.ApiLogs.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/api_logs"
        HTTP.Query.form(KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.ApiLogs {
    public enum Request {}
}

extension KnockManagementContracts2.V1.ApiLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRequestIdQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts2.V1.ApiLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var status: KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.Status?
        public var endpointType: KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType?
        public var path: KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.Path?
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(
            environment: String? = nil,
            branch: String? = nil,
            status: KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.Status? = nil,
            endpointType: KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType? = nil,
            path: KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.Path? = nil,
            startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            after: String? = nil,
            before: String? = nil,
            limit: Int64? = nil
        ) {
            self.environment = environment
            self.branch = branch
            self.status = status
            self.endpointType = endpointType
            self.path = path
            self.startingAt = startingAt
            self.endingAt = endingAt
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts2.V1.ApiLogs {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.ApiLogs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.ApiLog]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.ApiLog], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType.Choice {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType.List {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType.Choice.fields, node) { return .choice(value) }
                if let value = Knock.Management.read(Form.Repeated(KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case audiences
        case bulkOperations = "bulk_operations"
        case feeds
        case integrations
        case messages
        case objects
        case preferences
        case providers
        case schedules
        case tenants
        case users
        case workflows
    }
}

extension KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case audiences
        case bulkOperations = "bulk_operations"
        case feeds
        case integrations
        case messages
        case objects
        case preferences
        case providers
        case schedules
        case tenants
        case users
        case workflows
    }
}

extension KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.Path {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Knock.Management.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.ApiLogs.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case succeeded
        case failed
    }
}

extension KnockManagementContracts2.V1.ApiLogs.Request.GetQuery {
    public indirect enum EndpointType: Hashable, Sendable, Form.Coded {
        case choice(KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType.Choice)
        case list([KnockManagementContracts2.V1.ApiLogs.Request.GetQuery.EndpointType.List])
    }
}

extension KnockManagementContracts2.V1.ApiLogs.Request.GetQuery {
    public indirect enum Path: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
