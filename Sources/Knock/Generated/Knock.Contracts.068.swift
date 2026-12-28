public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Knock_Types

extension KnockContracts.API.V1.Providers.MsTeams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthCheck: AuthCheck.Interface, Sendable {
        public protocol Interface {
            func get(channelId: String, _ query: KnockContracts.API.V1.Providers.MsTeams.AuthCheck.Request.GetQuery) async throws(Knock.Failure) -> Knock.MsTeamsAuthCheckResponse
        }
    }
}

extension KnockContracts.API.V1.Providers.MsTeams.AuthCheck: HTTP.Interface {}

extension KnockContracts.API.V1.Providers.MsTeams.AuthCheck.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/providers/ms-teams"
        \.channelId
        "auth_check"
        HTTP.Query.form(KnockContracts.API.V1.Providers.MsTeams.AuthCheck.Request.GetQuery.self)
    }
}

extension KnockContracts.API.V1.Providers.MsTeams.AuthCheck {
    public enum Request {}
}

extension KnockContracts.API.V1.Providers.MsTeams.AuthCheck.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var msTeamsTenantObject: String

        public init(msTeamsTenantObject: String) {
            self.msTeamsTenantObject = msTeamsTenantObject
        }
    }
}
