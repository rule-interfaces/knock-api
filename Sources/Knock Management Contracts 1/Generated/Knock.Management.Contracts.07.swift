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
    public struct Broadcasts: Broadcasts.Interface, Sendable {
        public protocol Interface {
            var analytics: KnockManagementContracts1.V1.Broadcasts.Analytics { get }
            var unarchive: KnockManagementContracts1.V1.Broadcasts.Unarchive { get }
            var cancel: KnockManagementContracts1.V1.Broadcasts.Cancel { get }
            var run: KnockManagementContracts1.V1.Broadcasts.Run { get }
            var send: KnockManagementContracts1.V1.Broadcasts.Send { get }
            var validate: KnockManagementContracts1.V1.Broadcasts.Validate { get }
            func get(broadcastKey: String, _ query: KnockManagementContracts1.V1.Broadcasts.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.Broadcast
            func upsert(
                broadcastKey: String,
                _ query: KnockManagementContracts1.V1.Broadcasts.Request.UpsertQuery,
                _ request: KnockManagementContracts1.V1.Broadcasts.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Reply.Upsert
            func archive(
                broadcastKey: String,
                _ query: KnockManagementContracts1.V1.Broadcasts.Request.ArchiveQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Reply.Archive
            func list(_ query: KnockManagementContracts1.V1.Broadcasts.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Reply.List
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts: HTTP.Interface {}

extension KnockManagementContracts1.V1.Broadcasts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/broadcasts"
        \.broadcastKey
        HTTP.Query.form(KnockManagementContracts1.V1.Broadcasts.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/broadcasts"
        \.broadcastKey
        HTTP.Query.form(KnockManagementContracts1.V1.Broadcasts.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Broadcasts.Request.Upsert.self)
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/broadcasts"
        \.broadcastKey
        HTTP.Query.form(KnockManagementContracts1.V1.Broadcasts.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts1.V1.Broadcasts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/broadcasts"
        HTTP.Query.form(KnockManagementContracts1.V1.Broadcasts.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Broadcasts {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Broadcasts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var annotate: Bool?
        public var hideUncommittedChanges: Bool?

        public init(environment: String? = nil, branch: String? = nil, annotate: Bool? = nil, hideUncommittedChanges: Bool? = nil) {
            self.environment = environment
            self.branch = branch
            self.annotate = annotate
            self.hideUncommittedChanges = hideUncommittedChanges
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var annotate: Bool?

        public init(environment: String? = nil, branch: String? = nil, annotate: Bool? = nil) {
            self.environment = environment
            self.branch = branch
            self.annotate = annotate
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var broadcast: Knock.Management.BroadcastRequest

        public init(broadcast: Knock.Management.BroadcastRequest) {
            self.broadcast = broadcast
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var after: String?
        public var before: String?
        public var limit: Int64?
        public var annotate: Bool?
        public var hideUncommittedChanges: Bool?

        public init(environment: String? = nil, branch: String? = nil, after: String? = nil, before: String? = nil, limit: Int64? = nil, annotate: Bool? = nil, hideUncommittedChanges: Bool? = nil) {
            self.environment = environment
            self.branch = branch
            self.after = after
            self.before = before
            self.limit = limit
            self.annotate = annotate
            self.hideUncommittedChanges = hideUncommittedChanges
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Broadcasts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var broadcast: Knock.Management.Broadcast

        public init(broadcast: Knock.Management.Broadcast) {
            self.broadcast = broadcast
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}

extension KnockManagementContracts1.V1.Broadcasts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Broadcast]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Broadcast], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
