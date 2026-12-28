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
    public struct GuideGroups: GuideGroups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: KnockManagementContracts1.V1.GuideGroups.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.GuideGroups.Reply.List
            func get(guideGroupKey: String, _ query: KnockManagementContracts1.V1.GuideGroups.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.GuideGroup
            func update(
                guideGroupKey: String,
                _ query: KnockManagementContracts1.V1.GuideGroups.Request.UpdateQuery,
                _ request: KnockManagementContracts1.V1.GuideGroups.Request.Update
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.GuideGroups.Reply.Update
        }
    }
}

extension KnockManagementContracts1.V1.GuideGroups: HTTP.Interface {}

extension KnockManagementContracts1.V1.GuideGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/guide_groups"
        HTTP.Query.form(KnockManagementContracts1.V1.GuideGroups.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.GuideGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/guide_groups"
        \.guideGroupKey
        HTTP.Query.form(KnockManagementContracts1.V1.GuideGroups.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.GuideGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/guide_groups"
        \.guideGroupKey
        HTTP.Query.form(KnockManagementContracts1.V1.GuideGroups.Request.UpdateQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.GuideGroups.Request.Update.self)
    }
}

extension KnockManagementContracts1.V1.GuideGroups {
    public enum Request {}
}

extension KnockManagementContracts1.V1.GuideGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts1.V1.GuideGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts1.V1.GuideGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts1.V1.GuideGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var guideGroup: Knock.Management.GuideGroupRequest

        public init(guideGroup: Knock.Management.GuideGroupRequest) {
            self.guideGroup = guideGroup
        }
    }
}

extension KnockManagementContracts1.V1.GuideGroups {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.GuideGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.GuideGroup]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.GuideGroup], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts1.V1.GuideGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var guideGroup: Knock.Management.GuideGroup

        public init(guideGroup: Knock.Management.GuideGroup) {
            self.guideGroup = guideGroup
        }
    }
}
