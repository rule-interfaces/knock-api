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
    public struct MessageTypes: MessageTypes.Interface, Sendable {
        public protocol Interface {
            var unarchive: KnockManagementContracts1.V1.MessageTypes.Unarchive { get }
            var validate: KnockManagementContracts1.V1.MessageTypes.Validate { get }
            var discard: KnockManagementContracts1.V1.MessageTypes.Discard { get }
            func list(_ query: KnockManagementContracts1.V1.MessageTypes.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Reply.List
            func get(messageTypeKey: String, _ query: KnockManagementContracts1.V1.MessageTypes.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.MessageType
            func upsert(
                messageTypeKey: String,
                _ query: KnockManagementContracts1.V1.MessageTypes.Request.UpsertQuery,
                _ request: KnockManagementContracts1.V1.MessageTypes.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Reply.Upsert
            func delete(
                messageTypeKey: String,
                _ query: KnockManagementContracts1.V1.MessageTypes.Request.DeleteQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Reply.Delete
        }
    }
}

extension KnockManagementContracts1.V1.MessageTypes: HTTP.Interface {}

extension KnockManagementContracts1.V1.MessageTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/message_types"
        HTTP.Query.form(KnockManagementContracts1.V1.MessageTypes.Request.ListQuery.self)
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/message_types"
        \.messageTypeKey
        HTTP.Query.form(KnockManagementContracts1.V1.MessageTypes.Request.GetQuery.self)
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/message_types"
        \.messageTypeKey
        HTTP.Query.form(KnockManagementContracts1.V1.MessageTypes.Request.UpsertQuery.self)
        HTTP.Body.json(KnockManagementContracts1.V1.MessageTypes.Request.Upsert.self)
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/message_types"
        \.messageTypeKey
        HTTP.Query.form(KnockManagementContracts1.V1.MessageTypes.Request.DeleteQuery.self)
    }
}

extension KnockManagementContracts1.V1.MessageTypes {
    public enum Request {}
}

extension KnockManagementContracts1.V1.MessageTypes.Request {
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

extension KnockManagementContracts1.V1.MessageTypes.Request {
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

extension KnockManagementContracts1.V1.MessageTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var annotate: Bool?
        public var force: Bool?
        public var preserveSemver: Bool?
        public var commit: Bool?
        public var commitMessage: String?
        public var allowEmpty: Bool?

        public init(
            environment: String? = nil,
            branch: String? = nil,
            annotate: Bool? = nil,
            force: Bool? = nil,
            preserveSemver: Bool? = nil,
            commit: Bool? = nil,
            commitMessage: String? = nil,
            allowEmpty: Bool? = nil
        ) {
            self.environment = environment
            self.branch = branch
            self.annotate = annotate
            self.force = force
            self.preserveSemver = preserveSemver
            self.commit = commit
            self.commitMessage = commitMessage
            self.allowEmpty = allowEmpty
        }
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var messageType: Knock.Management.MessageTypeRequest

        public init(messageType: Knock.Management.MessageTypeRequest) {
            self.messageType = messageType
        }
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension KnockManagementContracts1.V1.MessageTypes {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.MessageTypes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.MessageType]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.MessageType], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var messageType: Knock.Management.MessageType

        public init(messageType: Knock.Management.MessageType) {
            self.messageType = messageType
        }
    }
}

extension KnockManagementContracts1.V1.MessageTypes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}
