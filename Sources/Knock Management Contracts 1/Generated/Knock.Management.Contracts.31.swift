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
    public struct Partials: Partials.Interface, Sendable {
        public protocol Interface {
            var validate: KnockManagementContracts1.V1.Partials.Validate { get }
            var discard: KnockManagementContracts1.V1.Partials.Discard { get }
            var unarchive: KnockManagementContracts1.V1.Partials.Unarchive { get }
            var preview: KnockManagementContracts1.V1.Partials.Preview { get }
            func get(partialKey: String, _ query: KnockManagementContracts1.V1.Partials.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.Partial
            func upsert(
                partialKey: String,
                _ query: KnockManagementContracts1.V1.Partials.Request.UpsertQuery,
                _ request: KnockManagementContracts1.V1.Partials.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Partials.Reply.Upsert
            func archive(
                partialKey: String,
                _ query: KnockManagementContracts1.V1.Partials.Request.ArchiveQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Partials.Reply.Archive
            func list(_ query: KnockManagementContracts1.V1.Partials.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Partials.Reply.List
        }
    }
}

extension KnockManagementContracts1.V1.Partials: HTTP.Interface {}

extension KnockManagementContracts1.V1.Partials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/partials"
        \.partialKey
        HTTP.Query.form(KnockManagementContracts1.V1.Partials.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.Partials.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/partials"
        \.partialKey
        HTTP.Query.form(KnockManagementContracts1.V1.Partials.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Partials.Request.Upsert.self)
    }
}

extension KnockManagementContracts1.V1.Partials.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/partials"
        \.partialKey
        HTTP.Query.form(KnockManagementContracts1.V1.Partials.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts1.V1.Partials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/partials"
        HTTP.Query.form(KnockManagementContracts1.V1.Partials.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Partials {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Partials.Request {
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

extension KnockManagementContracts1.V1.Partials.Request {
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

extension KnockManagementContracts1.V1.Partials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var partial: Knock.Management.PartialRequest

        public init(partial: Knock.Management.PartialRequest) {
            self.partial = partial
        }
    }
}

extension KnockManagementContracts1.V1.Partials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Partials.Request {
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

extension KnockManagementContracts1.V1.Partials {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Partials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var partial: Knock.Management.Partial

        public init(partial: Knock.Management.Partial) {
            self.partial = partial
        }
    }
}

extension KnockManagementContracts1.V1.Partials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}

extension KnockManagementContracts1.V1.Partials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Partial]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Partial], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
