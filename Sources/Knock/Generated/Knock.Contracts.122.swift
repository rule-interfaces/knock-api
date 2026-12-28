public import Knock_Types

extension Knock.Path.V1.Providers.MsTeams.Item {
    public struct Channels: Sendable {
        package let contract: KnockContracts.API
        package let channelId: String
    }
}

extension Knock.Path.V1.Providers.MsTeams.Item {
    public var channels: Knock.Path.V1.Providers.MsTeams.Item.Channels { .init(contract: contract, channelId: channelId) }
}

extension Knock.Path.V1.Providers.MsTeams.Item.Channels {
    public func list(
        msTeamsTenantObject: String,
        teamId: String,
        queryOptionsFilter: String? = nil,
        queryOptionsSelect: String? = nil
    ) async throws(Knock.Failure) -> Knock.ChannelsForMsTeamsProviderResponse {
        try await self.contract.v1.providers.msTeams.channels.list(
            channelId: self.channelId,
            KnockContracts.API.V1.Providers.MsTeams.Channels.Request.ListQuery(
                msTeamsTenantObject: msTeamsTenantObject,
                teamId: teamId,
                queryOptionsFilter: queryOptionsFilter,
                queryOptionsSelect: queryOptionsSelect
            )
        )
    }
}
