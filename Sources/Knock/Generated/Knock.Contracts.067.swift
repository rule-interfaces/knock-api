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
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            func list(channelId: String, _ query: KnockContracts.API.V1.Providers.MsTeams.Channels.Request.ListQuery) async throws(Knock.Failure) -> Knock.ChannelsForMsTeamsProviderResponse
        }
    }
}

extension KnockContracts.API.V1.Providers.MsTeams.Channels: HTTP.Interface {}

extension KnockContracts.API.V1.Providers.MsTeams.Channels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/providers/ms-teams"
        \.channelId
        "channels"
        HTTP.Query.form(KnockContracts.API.V1.Providers.MsTeams.Channels.Request.ListQuery.self)
    }
}

extension KnockContracts.API.V1.Providers.MsTeams.Channels {
    public enum Request {}
}

extension KnockContracts.API.V1.Providers.MsTeams.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var msTeamsTenantObject: String
        public var teamId: String
        @Named("query_options.$filter")
        public var queryOptionsFilter: String?
        @Named("query_options.$select")
        public var queryOptionsSelect: String?

        public init(msTeamsTenantObject: String, teamId: String, queryOptionsFilter: String? = nil, queryOptionsSelect: String? = nil) {
            self.msTeamsTenantObject = msTeamsTenantObject
            self.teamId = teamId
            self.queryOptionsFilter = queryOptionsFilter
            self.queryOptionsSelect = queryOptionsSelect
        }
    }
}
