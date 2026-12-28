public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Types

extension KnockContracts.API.V1.Users.Preferences {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChannelTypes: ChannelTypes.Interface, Sendable {
        public protocol Interface {
            func update(userId: String, id: String) async throws(Knock.Failure) -> Knock.PreferenceSet
            func update(userId: String, id: String, type: String) async throws(Knock.Failure) -> Knock.PreferenceSet
        }
    }
}

extension KnockContracts.API.V1.Users.Preferences.ChannelTypes: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Preferences.ChannelTypes.UpdateUserIdId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        "preferences"
        \.id
        "channel_types"
    }
}

extension KnockContracts.API.V1.Users.Preferences.ChannelTypes.UpdateUserIdIdType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        "preferences"
        \.id
        "channel_types"
        \.type
    }
}
