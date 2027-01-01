public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts2.V1.Channels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func replace(
                channelKey: String,
                _ request: KnockManagementContracts2.V1.Channels.Validate.Request.Replace
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Channels.Validate.Reply.Replace
        }
    }
}

extension KnockManagementContracts2.V1.Channels.Validate: HTTP.Interface {}

extension KnockManagementContracts2.V1.Channels.Validate.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/channels"
        \.channelKey
        "validate"
        HTTP.Body.json(KnockManagementContracts2.V1.Channels.Validate.Request.Replace.self)
    }
}

extension KnockManagementContracts2.V1.Channels.Validate {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Channels.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var channel: Knock.Management.ChannelRequest

        public init(channel: Knock.Management.ChannelRequest) {
            self.channel = channel
        }
    }
}

extension KnockManagementContracts2.V1.Channels.Validate {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Channels.Validate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var channel: Knock.Management.Channel

        public init(channel: Knock.Management.Channel) {
            self.channel = channel
        }
    }
}
