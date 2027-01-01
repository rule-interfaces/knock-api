public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            var validate: KnockManagementContracts2.V1.Channels.Validate { get }
            var analytics: KnockManagementContracts2.V1.Channels.Analytics { get }
            func list(_ query: KnockManagementContracts2.V1.Channels.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Channels.Reply.List
            func get(channelKey: String) async throws(Knock.Management.Failure) -> Knock.Management.Channel
            func replace(
                channelKey: String,
                _ request: KnockManagementContracts2.V1.Channels.Request.Replace
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Channels.Reply.Replace
            func delete(channelKey: String) async throws(Knock.Management.Failure) -> JSON
        }
    }
}

extension KnockManagementContracts2.V1.Channels: HTTP.Interface {}

extension KnockManagementContracts2.V1.Channels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/channels"
        HTTP.Query.form(KnockManagementContracts2.V1.Channels.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.Channels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/channels"
        \.channelKey
    }
}

extension KnockManagementContracts2.V1.Channels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/channels"
        \.channelKey
        HTTP.Body.json(KnockManagementContracts2.V1.Channels.Request.Replace.self)
    }
}

extension KnockManagementContracts2.V1.Channels.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/channels"
        \.channelKey
    }
}

extension KnockManagementContracts2.V1.Channels {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var include: [String]?
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, include: [String]? = nil, after: String? = nil, before: String? = nil, limit: Int64? = nil) {
            self.id = id
            self.include = include
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts2.V1.Channels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var channel: Knock.Management.ChannelRequest

        public init(channel: Knock.Management.ChannelRequest) {
            self.channel = channel
        }
    }
}

extension KnockManagementContracts2.V1.Channels {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Channels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.Channel]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.Channel], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.Channels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var channel: Knock.Management.Channel

        public init(channel: Knock.Management.Channel) {
            self.channel = channel
        }
    }
}
