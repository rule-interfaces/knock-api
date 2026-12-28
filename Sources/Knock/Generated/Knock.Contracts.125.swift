public import Knock_Types

extension Knock.Path.V1.Providers.MsTeams.Item {
    public struct Teams: Sendable {
        package let contract: KnockContracts.API
        package let channelId: String
    }
}

extension Knock.Path.V1.Providers.MsTeams.Item {
    public var teams: Knock.Path.V1.Providers.MsTeams.Item.Teams { .init(contract: contract, channelId: channelId) }
}

extension Knock.Path.V1.Providers.MsTeams.Item.Teams {
    public func list(
        msTeamsTenantObject: String,
        queryOptionsFilter: String? = nil,
        queryOptionsSelect: String? = nil,
        queryOptionsTop: Int64? = nil,
        queryOptionsSkiptoken: String? = nil
    ) async throws(Knock.Failure) -> Knock.TeamsForMsTeamsProviderResponse {
        try await self.contract.v1.providers.msTeams.teams.list(
            channelId: self.channelId,
            KnockContracts.API.V1.Providers.MsTeams.Teams.Request.ListQuery(
                msTeamsTenantObject: msTeamsTenantObject,
                queryOptionsFilter: queryOptionsFilter,
                queryOptionsSelect: queryOptionsSelect,
                queryOptionsTop: queryOptionsTop,
                queryOptionsSkiptoken: queryOptionsSkiptoken
            )
        )
    }
}
