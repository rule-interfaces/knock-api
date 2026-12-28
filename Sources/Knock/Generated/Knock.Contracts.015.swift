public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Knock_Types

extension KnockContracts.API.V1.Users.Feeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(userId: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Knock.Failure) -> Knock.UserInAppFeedSettingsResponse
        }
    }
}

extension KnockContracts.API.V1.Users.Feeds.Settings: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Feeds.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "feeds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "settings"
    }
}
