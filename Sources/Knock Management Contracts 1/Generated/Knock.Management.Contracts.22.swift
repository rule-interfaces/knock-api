public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commits: Commits.Interface, Sendable {
        public protocol Interface {
            var promote: KnockManagementContracts1.V1.Commits.Promote { get }
            var revert: KnockManagementContracts1.V1.Commits.Revert { get }
            func get(id: String) async throws(Knock.Management.Failure) -> Knock.Management.Commit
            func list(_ query: KnockManagementContracts1.V1.Commits.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Commits.Reply.List
            func commit(_ query: KnockManagementContracts1.V1.Commits.Request.CommitQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Commits.Reply.Commit
        }
    }
}

extension KnockManagementContracts1.V1.Commits: HTTP.Interface {}

extension KnockManagementContracts1.V1.Commits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/commits"
        \.id
    }
}

extension KnockManagementContracts1.V1.Commits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/commits"
        HTTP.Query.form(KnockManagementContracts1.V1.Commits.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.Commits.Commit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/commits"
        HTTP.Query.form(KnockManagementContracts1.V1.Commits.Request.CommitQuery.self)
    }
}

extension KnockManagementContracts1.V1.Commits {
    public enum Request {}
}

extension KnockManagementContracts1.V1.Commits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var promoted: Bool?
        public var resourceType: KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType?
        public var resourceId: String?
        public var promoteGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var promotedFromEnvironment: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(
            environment: String? = nil,
            branch: String? = nil,
            promoted: Bool? = nil,
            resourceType: KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType? = nil,
            resourceId: String? = nil,
            promoteGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            promotedFromEnvironment: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            after: String? = nil,
            before: String? = nil,
            limit: Int64? = nil
        ) {
            self.environment = environment
            self.branch = branch
            self.promoted = promoted
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.promoteGroupId = promoteGroupId
            self.promotedFromEnvironment = promotedFromEnvironment
            self.since = since
            self.until = until
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts1.V1.Commits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CommitQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var commitMessage: String?
        public var allowEmpty: Bool?
        public var resourceType: KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType?
        public var resourceId: String?

        public init(
            environment: String? = nil,
            branch: String? = nil,
            commitMessage: String? = nil,
            allowEmpty: Bool? = nil,
            resourceType: KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType? = nil,
            resourceId: String? = nil
        ) {
            self.environment = environment
            self.branch = branch
            self.commitMessage = commitMessage
            self.allowEmpty = allowEmpty
            self.resourceType = resourceType
            self.resourceId = resourceId
        }
    }
}

extension KnockManagementContracts1.V1.Commits {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Commits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Commit]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Commit], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts1.V1.Commits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}

extension KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType.Choice {
    public var description: String { rawValue }
}

extension KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType.List {
    public var description: String { rawValue }
}

extension KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType.Choice.fields, node) { return .choice(value) }
                if let value = Knock.Management.read(Form.Repeated(KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case audience
        case emailLayout = "email_layout"
        case guide
        case messageType = "message_type"
        case partial
        case reusableRequest = "reusable_request"
        case translation
        case workflow
    }
}

extension KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case audience
        case emailLayout = "email_layout"
        case guide
        case messageType = "message_type"
        case partial
        case reusableRequest = "reusable_request"
        case translation
        case workflow
    }
}

extension KnockManagementContracts1.V1.Commits.Request.ListQuery {
    public indirect enum ResourceType: Hashable, Sendable, Form.Coded {
        case choice(KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType.Choice)
        case list([KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType.List])
    }
}

extension KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType.Choice {
    public var description: String { rawValue }
}

extension KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType.List {
    public var description: String { rawValue }
}

extension KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType.Choice.fields, node) { return .choice(value) }
                if let value = Knock.Management.read(Form.Repeated(KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case audience
        case emailLayout = "email_layout"
        case guide
        case messageType = "message_type"
        case partial
        case reusableRequest = "reusable_request"
        case translation
        case workflow
    }
}

extension KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case audience
        case emailLayout = "email_layout"
        case guide
        case messageType = "message_type"
        case partial
        case reusableRequest = "reusable_request"
        case translation
        case workflow
    }
}

extension KnockManagementContracts1.V1.Commits.Request.CommitQuery {
    public indirect enum ResourceType: Hashable, Sendable, Form.Coded {
        case choice(KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType.Choice)
        case list([KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType.List])
    }
}
