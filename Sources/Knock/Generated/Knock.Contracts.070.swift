import Coder_Macros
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
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            func list(channelId: String, _ query: KnockContracts.API.V1.Providers.MsTeams.Teams.Request.ListQuery) async throws(Knock.Failure) -> Knock.TeamsForMsTeamsProviderResponse
        }
    }
}

extension KnockContracts.API.V1.Providers.MsTeams.Teams: HTTP.Interface {}

extension KnockContracts.API.V1.Providers.MsTeams.Teams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/providers/ms-teams"
        \.channelId
        "teams"
        HTTP.Query.form(KnockContracts.API.V1.Providers.MsTeams.Teams.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Providers.MsTeams.Teams {
    public enum Request {}
}

extension KnockContracts.API.V1.Providers.MsTeams.Teams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var msTeamsTenantObject: String
        @Named("query_options.$filter")
        public var queryOptionsFilter: String?
        @Named("query_options.$select")
        public var queryOptionsSelect: String?
        @Named("query_options.$top")
        public var queryOptionsTop: Int64?
        @Named("query_options.$skiptoken")
        public var queryOptionsSkiptoken: String?

        public init(msTeamsTenantObject: String, queryOptionsFilter: String? = nil, queryOptionsSelect: String? = nil, queryOptionsTop: Int64? = nil, queryOptionsSkiptoken: String? = nil) {
            self.msTeamsTenantObject = msTeamsTenantObject
            self.queryOptionsFilter = queryOptionsFilter
            self.queryOptionsSelect = queryOptionsSelect
            self.queryOptionsTop = queryOptionsTop
            self.queryOptionsSkiptoken = queryOptionsSkiptoken
        }
    }
}
