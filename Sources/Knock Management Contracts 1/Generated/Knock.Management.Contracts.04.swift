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
    public struct Goals: Goals.Interface, Sendable {
        public protocol Interface {
            var validate: KnockManagementContracts1.V1.Goals.Validate { get }
            var attachments: KnockManagementContracts1.V1.Goals.Attachments { get }
            func list(_ query: KnockManagementContracts1.V1.Goals.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Reply.List
            func get(goalKey: String, _ query: KnockManagementContracts1.V1.Goals.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.Goal
            func upsert(
                goalKey: String,
                _ query: KnockManagementContracts1.V1.Goals.Request.UpsertQuery,
                _ request: KnockManagementContracts1.V1.Goals.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Reply.Upsert
            func archive(goalKey: String, _ query: KnockManagementContracts1.V1.Goals.Request.ArchiveQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Reply.Archive
            func clone(
                goalKey: String,
                _ query: KnockManagementContracts1.V1.Goals.Request.CloneQuery,
                _ request: KnockManagementContracts1.V1.Goals.Request.Clone
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Reply.Clone
        }
    }
}

extension KnockManagementContracts1.V1.Goals: HTTP.Interface {}

extension KnockManagementContracts1.V1.Goals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/goals"
        HTTP.Query.form(KnockManagementContracts1.V1.Goals.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Goals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/goals"
        \.goalKey
        HTTP.Query.form(KnockManagementContracts1.V1.Goals.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.Goals.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/goals"
        \.goalKey
        HTTP.Query.form(KnockManagementContracts1.V1.Goals.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Goals.Request.Upsert.self)
    }
}

extension KnockManagementContracts1.V1.Goals.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/goals"
        \.goalKey
        HTTP.Query.form(KnockManagementContracts1.V1.Goals.Request.ArchiveQuery.self)
    }
}

extension KnockManagementContracts1.V1.Goals.Clone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/goals"
        \.goalKey
        "clone"
        HTTP.Query.form(KnockManagementContracts1.V1.Goals.Request.CloneQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.Goals.Request.Clone.self)
    }
}

extension KnockManagementContracts1.V1.Goals {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Goals.Request {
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

extension KnockManagementContracts1.V1.Goals.Request {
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

extension KnockManagementContracts1.V1.Goals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var annotate: Bool?

        public init(environment: String? = nil, annotate: Bool? = nil) {
            self.environment = environment
            self.annotate = annotate
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var goal: Knock.Management.GoalRequest

        public init(goal: Knock.Management.GoalRequest) {
            self.goal = goal
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CloneQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clone: Hashable, Sendable, JSON.Coded {
        public var clone: Knock.Management.CloneGoalRequest

        public init(clone: Knock.Management.CloneGoalRequest) {
            self.clone = clone
        }
    }
}

extension KnockManagementContracts1.V1.Goals {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Goals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Goal]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Goal], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var goal: Knock.Management.Goal

        public init(goal: Knock.Management.Goal) {
            self.goal = goal
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}

extension KnockManagementContracts1.V1.Goals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clone: Hashable, Sendable, JSON.Coded {
        public var goal: Knock.Management.Goal

        public init(goal: Knock.Management.Goal) {
            self.goal = goal
        }
    }
}
