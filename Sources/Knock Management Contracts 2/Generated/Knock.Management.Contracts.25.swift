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
    public struct ReusableRequests: ReusableRequests.Interface, Sendable {
        public protocol Interface {
            var discard: KnockManagementContracts2.V1.ReusableRequests.Discard { get }
            var validate: KnockManagementContracts2.V1.ReusableRequests.Validate { get }
            var unarchive: KnockManagementContracts2.V1.ReusableRequests.Unarchive { get }
            func list(_ query: KnockManagementContracts2.V1.ReusableRequests.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ReusableRequests.Reply.List
            func get(reusableRequestKey: String, _ query: KnockManagementContracts2.V1.ReusableRequests.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.ReusableRequest
            func upsert(
                reusableRequestKey: String,
                _ query: KnockManagementContracts2.V1.ReusableRequests.Request.UpsertQuery,
                _ request: KnockManagementContracts2.V1.ReusableRequests.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ReusableRequests.Reply.Upsert
            func archive(
                reusableRequestKey: String,
                _ query: KnockManagementContracts2.V1.ReusableRequests.Request.ArchiveQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ReusableRequests.Reply.Archive
        }
    }
}

extension KnockManagementContracts2.V1.ReusableRequests: HTTP.Interface {}

extension KnockManagementContracts2.V1.ReusableRequests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reusable_requests"
        HTTP.Query.form(KnockManagementContracts2.V1.ReusableRequests.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reusable_requests"
        \.reusableRequestKey
        HTTP.Query.form(KnockManagementContracts2.V1.ReusableRequests.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reusable_requests"
        \.reusableRequestKey
        HTTP.Query.form(KnockManagementContracts2.V1.ReusableRequests.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.ReusableRequests.Request.Upsert.self)
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reusable_requests"
        \.reusableRequestKey
        HTTP.Query.form(KnockManagementContracts2.V1.ReusableRequests.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts2.V1.ReusableRequests {
    public enum Request {}
}

extension KnockManagementContracts2.V1.ReusableRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var annotate: Bool?
        public var hideUncommittedChanges: Bool?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(environment: String? = nil, branch: String? = nil, annotate: Bool? = nil, hideUncommittedChanges: Bool? = nil, after: String? = nil, before: String? = nil, limit: Int64? = nil) {
            self.environment = environment
            self.branch = branch
            self.annotate = annotate
            self.hideUncommittedChanges = hideUncommittedChanges
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Request {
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

extension KnockManagementContracts2.V1.ReusableRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var annotate: Bool?
        public var force: Bool?
        public var commit: Bool?
        public var commitMessage: String?
        public var allowEmpty: Bool?

        public init(environment: String? = nil, branch: String? = nil, annotate: Bool? = nil, force: Bool? = nil, commit: Bool? = nil, commitMessage: String? = nil, allowEmpty: Bool? = nil) {
            self.environment = environment
            self.branch = branch
            self.annotate = annotate
            self.force = force
            self.commit = commit
            self.commitMessage = commitMessage
            self.allowEmpty = allowEmpty
        }
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var reusableRequest: Knock.Management.ReusableRequestRequest

        public init(reusableRequest: Knock.Management.ReusableRequestRequest) {
            self.reusableRequest = reusableRequest
        }
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.ReusableRequests {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.ReusableRequests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.ReusableRequest]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.ReusableRequest], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var reusableRequest: Knock.Management.ReusableRequest

        public init(reusableRequest: Knock.Management.ReusableRequest) {
            self.reusableRequest = reusableRequest
        }
    }
}

extension KnockManagementContracts2.V1.ReusableRequests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}
