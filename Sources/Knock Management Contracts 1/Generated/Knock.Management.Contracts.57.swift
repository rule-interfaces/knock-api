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
    public struct Guides: Guides.Interface, Sendable {
        public protocol Interface {
            var activate: KnockManagementContracts1.V1.Guides.Activate { get }
            var analytics: KnockManagementContracts1.V1.Guides.Analytics { get }
            var validate: KnockManagementContracts1.V1.Guides.Validate { get }
            var discard: KnockManagementContracts1.V1.Guides.Discard { get }
            var unarchive: KnockManagementContracts1.V1.Guides.Unarchive { get }
            func list(_ query: KnockManagementContracts1.V1.Guides.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Guides.Reply.List
            func get(guideKey: String, _ query: KnockManagementContracts1.V1.Guides.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.Guide
            func upsert(
                guideKey: String,
                _ query: KnockManagementContracts1.V1.Guides.Request.UpsertQuery,
                _ request: KnockManagementContracts1.V1.Guides.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Guides.Reply.Upsert
            func archive(
                guideKey: String,
                _ query: KnockManagementContracts1.V1.Guides.Request.ArchiveQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Guides.Reply.Archive
        }
    }
}

extension KnockManagementContracts1.V1.Guides: HTTP.Interface {}

extension KnockManagementContracts1.V1.Guides.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/guides"
        HTTP.Query.form(KnockManagementContracts1.V1.Guides.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Guides.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/guides"
        \.guideKey
        HTTP.Query.form(KnockManagementContracts1.V1.Guides.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.Guides.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/guides"
        \.guideKey
        HTTP.Query.form(KnockManagementContracts1.V1.Guides.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Guides.Request.Upsert.self)
    }
}

extension KnockManagementContracts1.V1.Guides.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/guides"
        \.guideKey
        HTTP.Query.form(KnockManagementContracts1.V1.Guides.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts1.V1.Guides {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Guides.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var annotate: Bool?
        public var hideUncommittedChanges: Bool?
        public var after: String?
        public var before: String?
        public var limit: Int64?
        public var includeJsonSchema: Bool?

        public init(
            environment: String? = nil,
            branch: String? = nil,
            annotate: Bool? = nil,
            hideUncommittedChanges: Bool? = nil,
            after: String? = nil,
            before: String? = nil,
            limit: Int64? = nil,
            includeJsonSchema: Bool? = nil
        ) {
            self.environment = environment
            self.branch = branch
            self.annotate = annotate
            self.hideUncommittedChanges = hideUncommittedChanges
            self.after = after
            self.before = before
            self.limit = limit
            self.includeJsonSchema = includeJsonSchema
        }
    }
}

extension KnockManagementContracts1.V1.Guides.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var annotate: Bool?
        public var hideUncommittedChanges: Bool?
        public var includeJsonSchema: Bool?

        public init(environment: String? = nil, branch: String? = nil, annotate: Bool? = nil, hideUncommittedChanges: Bool? = nil, includeJsonSchema: Bool? = nil) {
            self.environment = environment
            self.branch = branch
            self.annotate = annotate
            self.hideUncommittedChanges = hideUncommittedChanges
            self.includeJsonSchema = includeJsonSchema
        }
    }
}

extension KnockManagementContracts1.V1.Guides.Request {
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

extension KnockManagementContracts1.V1.Guides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var guide: Knock.Management.GuideRequest

        public init(guide: Knock.Management.GuideRequest) {
            self.guide = guide
        }
    }
}

extension KnockManagementContracts1.V1.Guides.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Guides {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Guides.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Guide]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Guide], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts1.V1.Guides.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var guide: Knock.Management.Guide

        public init(guide: Knock.Management.Guide) {
            self.guide = guide
        }
    }
}

extension KnockManagementContracts1.V1.Guides.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}
