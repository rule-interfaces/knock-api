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
    public struct EmailLayouts: EmailLayouts.Interface, Sendable {
        public protocol Interface {
            var preview: KnockManagementContracts1.V1.EmailLayouts.Preview { get }
            var discard: KnockManagementContracts1.V1.EmailLayouts.Discard { get }
            var `default`: KnockManagementContracts1.V1.EmailLayouts.Default { get }
            var unarchive: KnockManagementContracts1.V1.EmailLayouts.Unarchive { get }
            var validate: KnockManagementContracts1.V1.EmailLayouts.Validate { get }
            func get(emailLayoutKey: String, _ query: KnockManagementContracts1.V1.EmailLayouts.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.EmailLayout
            func upsert(
                emailLayoutKey: String,
                _ query: KnockManagementContracts1.V1.EmailLayouts.Request.UpsertQuery,
                _ request: KnockManagementContracts1.V1.EmailLayouts.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.EmailLayouts.Reply.Upsert
            func archive(
                emailLayoutKey: String,
                _ query: KnockManagementContracts1.V1.EmailLayouts.Request.ArchiveQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.EmailLayouts.Reply.Archive
            func list(_ query: KnockManagementContracts1.V1.EmailLayouts.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.EmailLayouts.Reply.List
        }
    }
}

extension KnockManagementContracts1.V1.EmailLayouts: HTTP.Interface {}

extension KnockManagementContracts1.V1.EmailLayouts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/email_layouts"
        \.emailLayoutKey
        HTTP.Query.form(KnockManagementContracts1.V1.EmailLayouts.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/email_layouts"
        \.emailLayoutKey
        HTTP.Query.form(KnockManagementContracts1.V1.EmailLayouts.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.EmailLayouts.Request.Upsert.self)
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/email_layouts"
        \.emailLayoutKey
        HTTP.Query.form(KnockManagementContracts1.V1.EmailLayouts.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/email_layouts"
        HTTP.Query.form(KnockManagementContracts1.V1.EmailLayouts.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.EmailLayouts {
    public enum Request {}
}

extension KnockManagementContracts1.V1.EmailLayouts.Request {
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

extension KnockManagementContracts1.V1.EmailLayouts.Request {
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

extension KnockManagementContracts1.V1.EmailLayouts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var emailLayout: Knock.Management.EmailLayoutRequest

        public init(emailLayout: Knock.Management.EmailLayoutRequest) {
            self.emailLayout = emailLayout
        }
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.Request {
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

extension KnockManagementContracts1.V1.EmailLayouts {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.EmailLayouts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var emailLayout: Knock.Management.EmailLayout

        public init(emailLayout: Knock.Management.EmailLayout) {
            self.emailLayout = emailLayout
        }
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}

extension KnockManagementContracts1.V1.EmailLayouts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.EmailLayout]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.EmailLayout], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
