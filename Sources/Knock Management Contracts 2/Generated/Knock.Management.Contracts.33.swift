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
    public struct ChannelGroups: ChannelGroups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: KnockManagementContracts2.V1.ChannelGroups.Request.ListQuery) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ChannelGroups.Reply.List
            func get(channelGroupKey: String) async throws(Knock.Management.Failure) -> Knock.Management.ChannelGroup
            func upsert(
                channelGroupKey: String,
                _ request: KnockManagementContracts2.V1.ChannelGroups.Request.Upsert
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ChannelGroups.Reply.Upsert
            func delete(channelGroupKey: String) async throws(Knock.Management.Failure)
        }
    }
}

extension KnockManagementContracts2.V1.ChannelGroups: HTTP.Interface {}

extension KnockManagementContracts2.V1.ChannelGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/channel_groups"
        HTTP.Query.form(KnockManagementContracts2.V1.ChannelGroups.Request.ListQuery.self)
    }
}

extension KnockManagementContracts2.V1.ChannelGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/channel_groups"
        \.channelGroupKey
    }
}

extension KnockManagementContracts2.V1.ChannelGroups.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/channel_groups"
        \.channelGroupKey
        HTTP.Body.json(KnockManagementContracts2.V1.ChannelGroups.Request.Upsert.self)
    }
}

extension KnockManagementContracts2.V1.ChannelGroups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/channel_groups"
        \.channelGroupKey
    }
}

extension KnockManagementContracts2.V1.ChannelGroups {
    public enum Request {}
}

extension KnockManagementContracts2.V1.ChannelGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var limit: Int64?

        public init(after: String? = nil, before: String? = nil, limit: Int64? = nil) {
            self.after = after
            self.before = before
            self.limit = limit
        }
    }
}

extension KnockManagementContracts2.V1.ChannelGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var channelGroup: Knock.Management.ChannelGroupRequest

        public init(channelGroup: Knock.Management.ChannelGroupRequest) {
            self.channelGroup = channelGroup
        }
    }
}

extension KnockManagementContracts2.V1.ChannelGroups {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.ChannelGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.Management.ChannelGroup]
        public var pageInfo: Knock.Management.PageInfo

        public init(entries: [Knock.Management.ChannelGroup], pageInfo: Knock.Management.PageInfo) {
            self.entries = entries
            self.pageInfo = pageInfo
        }
    }
}

extension KnockManagementContracts2.V1.ChannelGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var channelGroup: Knock.Management.ChannelGroup

        public init(channelGroup: Knock.Management.ChannelGroup) {
            self.channelGroup = channelGroup
        }
    }
}
