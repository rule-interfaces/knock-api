public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Types

extension KnockContracts.API.V1.Users.PreferenceCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SignedUrl: SignedUrl.Interface, Sendable {
        public protocol Interface {
            func create(userId: String) async throws(Knock.Failure) -> Knock.PreferenceCenterSignedUrlResponse
        }
    }
}

extension KnockContracts.API.V1.Users.PreferenceCenter.SignedUrl: HTTP.Interface {}

extension KnockContracts.API.V1.Users.PreferenceCenter.SignedUrl.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "preference_center/signed_url"
    }
}
