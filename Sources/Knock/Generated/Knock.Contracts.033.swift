public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Types

extension KnockContracts.API.V1.Objects.Preferences {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChannelTypes: ChannelTypes.Interface, Sendable {
        public protocol Interface {
            func update(collection: String, objectId: String, id: String, type: String) async throws(Knock.Failure) -> Knock.PreferenceSet
            func update(collection: String, objectId: String, id: String) async throws(Knock.Failure) -> Knock.PreferenceSet
        }
    }
}

extension KnockContracts.API.V1.Objects.Preferences.ChannelTypes: HTTP.Interface {}

extension KnockContracts.API.V1.Objects.Preferences.ChannelTypes.UpdateCollectionObjectIdIdType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/objects"
        \.collection
        \.objectId
        "preferences"
        \.id
        "channel_types"
        \.type
    }
}

extension KnockContracts.API.V1.Objects.Preferences.ChannelTypes.UpdateCollectionObjectIdId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/objects"
        \.collection
        \.objectId
        "preferences"
        \.id
        "channel_types"
    }
}
