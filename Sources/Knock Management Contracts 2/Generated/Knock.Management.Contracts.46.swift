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

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLogs: AuditLogs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: KnockManagementContracts2.V1.AuditLogs.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.AuditLogs.Reply.List
        }
    }
}

extension KnockManagementContracts2.V1.AuditLogs: HTTP.Interface {}

extension KnockManagementContracts2.V1.AuditLogs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/audit_logs"
        HTTP.Query.form(KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.AuditLogs {
    public enum Request {}
}

extension KnockManagementContracts2.V1.AuditLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var action: KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.Action?
        public var actorId: KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ActorId?
        public var resourceType: KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(
            environment: String? = nil,
            action: KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.Action? = nil,
            actorId: KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ActorId? = nil,
            resourceType: KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            after: String? = nil,
            before: String? = nil,
            limit: Int64? = nil
        ) {
            self.environment = environment
            self.action = action
            self.actorId = actorId
            self.resourceType = resourceType
            self.since = since
            self.until = until
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts2.V1.AuditLogs {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.AuditLogs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.AuditLog]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.AuditLog], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.Action {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Knock.Management.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ActorId {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields, node) { return .text(value) }
                if let value = Knock.Management.read(Form.Repeated(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType.Choice {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType.List {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType.Choice.fields, node) { return .choice(value) }
                if let value = Knock.Management.read(Form.Repeated(KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case accountUser = "account_user"
        case apiKey = "api_key"
        case asset
        case audience
        case broadcast
        case channel
        case channelGroup = "channel_group"
        case emailLayout = "email_layout"
        case environment
        case environmentDefaults = "environment_defaults"
        case eventActionMapping = "event_action_mapping"
        case externalAudience = "external_audience"
        case goal
        case guide
        case guideGroup = "guide_group"
        case invite
        case member
        case messageType = "message_type"
        case object
        case partial
        case permissionGroup = "permission_group"
        case preferenceCategory = "preference_category"
        case preferenceCenter = "preference_center"
        case preferenceCenterDomain = "preference_center_domain"
        case reusableRequest = "reusable_request"
        case serviceToken = "service_token"
        case signingKey = "signing_key"
        case source
        case subscription
        case tag
        case translation
        case user
        case variable
        case view
        case warehouse
        case webhook
        case workflow
    }
}

extension KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case accountUser = "account_user"
        case apiKey = "api_key"
        case asset
        case audience
        case broadcast
        case channel
        case channelGroup = "channel_group"
        case emailLayout = "email_layout"
        case environment
        case environmentDefaults = "environment_defaults"
        case eventActionMapping = "event_action_mapping"
        case externalAudience = "external_audience"
        case goal
        case guide
        case guideGroup = "guide_group"
        case invite
        case member
        case messageType = "message_type"
        case object
        case partial
        case permissionGroup = "permission_group"
        case preferenceCategory = "preference_category"
        case preferenceCenter = "preference_center"
        case preferenceCenterDomain = "preference_center_domain"
        case reusableRequest = "reusable_request"
        case serviceToken = "service_token"
        case signingKey = "signing_key"
        case source
        case subscription
        case tag
        case translation
        case user
        case variable
        case view
        case warehouse
        case webhook
        case workflow
    }
}

extension KnockManagementContracts2.V1.AuditLogs.Request.ListQuery {
    public indirect enum Action: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension KnockManagementContracts2.V1.AuditLogs.Request.ListQuery {
    public indirect enum ActorId: Hashable, Sendable, Form.Coded {
        case text(Coder::Coder.Text<IETF.RFC.`9562`.UUID>)
        case list([Coder::Coder.Text<IETF.RFC.`9562`.UUID>])
    }
}

extension KnockManagementContracts2.V1.AuditLogs.Request.ListQuery {
    public indirect enum ResourceType: Hashable, Sendable, Form.Coded {
        case choice(KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType.Choice)
        case list([KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType.List])
    }
}
