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

extension KnockContracts.API.V1.Providers.MsTeams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RevokeAccess: RevokeAccess.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                channelId: String,
                _ query: KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Failure) -> KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.Reply.CallAsFunction
        }
    }
}

extension KnockContracts.API.V1.Providers.MsTeams.RevokeAccess: HTTP.Interface {}

extension KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/providers/ms-teams"
        \.channelId
        "revoke_access"
        HTTP.Query.form(KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockContracts.API.V1.Providers.MsTeams.RevokeAccess {
    public enum RequestValues {}
}

extension KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var msTeamsTenantObject: String

        public init(msTeamsTenantObject: String) {
            self.msTeamsTenantObject = msTeamsTenantObject
        }
    }
}

extension KnockContracts.API.V1.Providers.MsTeams.RevokeAccess {
    public enum Reply {}
}

extension KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var ok: String?

        public init(ok: String? = nil) {
            self.ok = ok
        }
    }
}
