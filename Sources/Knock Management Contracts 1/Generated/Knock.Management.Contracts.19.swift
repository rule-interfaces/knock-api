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
    public struct Workflows: Workflows.Interface, Sendable {
        public protocol Interface {
            var validate: KnockManagementContracts1.V1.Workflows.Validate { get }
            var unarchive: KnockManagementContracts1.V1.Workflows.Unarchive { get }
            var steps: KnockManagementContracts1.V1.Workflows.Steps { get }
            var discard: KnockManagementContracts1.V1.Workflows.Discard { get }
            var run: KnockManagementContracts1.V1.Workflows.Run { get }
            var activate: KnockManagementContracts1.V1.Workflows.Activate { get }
            var analytics: KnockManagementContracts1.V1.Workflows.Analytics { get }
            func get(workflowKey: String, _ query: KnockManagementContracts1.V1.Workflows.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.ShowWorkflowResponse
            func upsert(
                workflowKey: String,
                _ query: KnockManagementContracts1.V1.Workflows.Request.UpsertQuery,
                _ request: KnockManagementContracts1.V1.Workflows.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Reply.Upsert
            func archive(
                workflowKey: String,
                _ query: KnockManagementContracts1.V1.Workflows.Request.ArchiveQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Reply.Archive
            func list(_ query: KnockManagementContracts1.V1.Workflows.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Reply.List
        }
    }
}

extension KnockManagementContracts1.V1.Workflows: HTTP.Interface {}

extension KnockManagementContracts1.V1.Workflows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workflows"
        \.workflowKey
        HTTP.Query.form(KnockManagementContracts1.V1.Workflows.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.Workflows.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/workflows"
        \.workflowKey
        HTTP.Query.form(KnockManagementContracts1.V1.Workflows.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Workflows.Request.Upsert.self)
    }
}

extension KnockManagementContracts1.V1.Workflows.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/workflows"
        \.workflowKey
        HTTP.Query.form(KnockManagementContracts1.V1.Workflows.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts1.V1.Workflows.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workflows"
        HTTP.Query.form(KnockManagementContracts1.V1.Workflows.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Workflows {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Workflows.Request {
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

extension KnockManagementContracts1.V1.Workflows.Request {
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

extension KnockManagementContracts1.V1.Workflows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var workflow: Knock.Management.WorkflowRequest

        public init(workflow: Knock.Management.WorkflowRequest) {
            self.workflow = workflow
        }
    }
}

extension KnockManagementContracts1.V1.Workflows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Workflows.Request {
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

extension KnockManagementContracts1.V1.Workflows {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Workflows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var workflow: Knock.Management.Workflow

        public init(workflow: Knock.Management.Workflow) {
            self.workflow = workflow
        }
    }
}

extension KnockManagementContracts1.V1.Workflows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String
        public var workflow: Knock.Management.Workflow

        public init(result: String, workflow: Knock.Management.Workflow) {
            self.result = result
            self.workflow = workflow
        }
    }
}

extension KnockManagementContracts1.V1.Workflows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Workflow]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Workflow], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}
