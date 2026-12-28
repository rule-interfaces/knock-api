public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Types

extension KnockContracts.API.V1.Users.PreferenceCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(userId: String) async throws(Knock.Failure) -> Knock.PreferenceCenterConfigWithMetadata
        }
    }
}

extension KnockContracts.API.V1.Users.PreferenceCenter.Config: HTTP.Interface {}

extension KnockContracts.API.V1.Users.PreferenceCenter.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "preference_center/config"
    }
}
