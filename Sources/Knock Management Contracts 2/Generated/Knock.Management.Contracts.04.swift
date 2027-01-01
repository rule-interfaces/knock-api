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
    public struct Audiences: Audiences.Interface, Sendable {
        public protocol Interface {
            var discard: KnockManagementContracts2.V1.Audiences.Discard { get }
            var unarchive: KnockManagementContracts2.V1.Audiences.Unarchive { get }
            var validate: KnockManagementContracts2.V1.Audiences.Validate { get }
            func list(_ query: KnockManagementContracts2.V1.Audiences.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Audiences.Reply.List
            func get(audienceKey: String, _ query: KnockManagementContracts2.V1.Audiences.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.Audience
            func upsert(
                audienceKey: String,
                _ query: KnockManagementContracts2.V1.Audiences.Request.UpsertQuery,
                _ request: KnockManagementContracts2.V1.Audiences.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Audiences.Reply.Upsert
            func archive(
                audienceKey: String,
                _ query: KnockManagementContracts2.V1.Audiences.Request.ArchiveQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Audiences.Reply.Archive
        }
    }
}

extension KnockManagementContracts2.V1.Audiences: HTTP.Interface {}

extension KnockManagementContracts2.V1.Audiences.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/audiences"
        HTTP.Query.form(KnockManagementContracts2.V1.Audiences.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.Audiences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/audiences"
        \.audienceKey
        HTTP.Query.form(KnockManagementContracts2.V1.Audiences.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.Audiences.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/audiences"
        \.audienceKey
        HTTP.Query.form(KnockManagementContracts2.V1.Audiences.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.Audiences.Request.Upsert.self)
    }
}

extension KnockManagementContracts2.V1.Audiences.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/audiences"
        \.audienceKey
        HTTP.Query.form(KnockManagementContracts2.V1.Audiences.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts2.V1.Audiences {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Audiences.Request {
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

extension KnockManagementContracts2.V1.Audiences.Request {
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

extension KnockManagementContracts2.V1.Audiences.Request {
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

extension KnockManagementContracts2.V1.Audiences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var audience: Knock.Management.AudienceRequest

        public init(audience: Knock.Management.AudienceRequest) {
            self.audience = audience
        }
    }
}

extension KnockManagementContracts2.V1.Audiences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts2.V1.Audiences {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Audiences.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Audience]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Audience], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.Audiences.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var audience: Knock.Management.Audience

        public init(audience: Knock.Management.Audience) {
            self.audience = audience
        }
    }
}

extension KnockManagementContracts2.V1.Audiences.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}
