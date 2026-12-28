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
public import Knock_Types

extension KnockContracts.API.V1.Providers.Slack {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RevokeAccess: RevokeAccess.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                channelId: String,
                _ query: KnockContracts.API.V1.Providers.Slack.RevokeAccess.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Failure) -> KnockContracts.API.V1.Providers.Slack.RevokeAccess.Reply.CallAsFunction
        }
    }
}

extension KnockContracts.API.V1.Providers.Slack.RevokeAccess: HTTP.Interface {}

extension KnockContracts.API.V1.Providers.Slack.RevokeAccess.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/providers/slack"
        \.channelId
        "revoke_access"
        HTTP.Query.form(KnockContracts.API.V1.Providers.Slack.RevokeAccess.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockContracts.API.V1.Providers.Slack.RevokeAccess {
    public enum RequestValues {}
}

extension KnockContracts.API.V1.Providers.Slack.RevokeAccess.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var accessTokenObject: String

        public init(accessTokenObject: String) {
            self.accessTokenObject = accessTokenObject
        }
    }
}

extension KnockContracts.API.V1.Providers.Slack.RevokeAccess {
    public enum Reply {}
}

extension KnockContracts.API.V1.Providers.Slack.RevokeAccess.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var ok: String?

        public init(ok: String? = nil) {
            self.ok = ok
        }
    }
}
