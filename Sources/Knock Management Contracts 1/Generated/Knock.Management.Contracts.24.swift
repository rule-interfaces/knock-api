public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Management_Types

extension KnockManagementContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChannelProviders: ChannelProviders.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Knock.Management.Failure) -> Knock.Management.ChannelProvidersResponse
            func get(providerId: String) async throws(Knock.Management.Failure) -> Knock.Management.ChannelProvider
        }
    }
}

extension KnockManagementContracts1.V1.ChannelProviders: HTTP.Interface {}

extension KnockManagementContracts1.V1.ChannelProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/channel_providers"
    }
}

extension KnockManagementContracts1.V1.ChannelProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/channel_providers"
        \.providerId
    }
}
