public import Knock_Types

extension Knock.Path.V1.Providers.MsTeams.Item {
    public struct AuthCheck: Sendable {
        package let contract: KnockContracts.API
        package let channelId: String
    }
}

extension Knock.Path.V1.Providers.MsTeams.Item {
    public var authCheck: Knock.Path.V1.Providers.MsTeams.Item.AuthCheck { .init(contract: contract, channelId: channelId) }
}

extension Knock.Path.V1.Providers.MsTeams.Item.AuthCheck {
    public func get(msTeamsTenantObject: String) async throws(Knock.Failure) -> Knock.MsTeamsAuthCheckResponse {
        try await self.contract.v1.providers.msTeams.authCheck.get(
            channelId: self.channelId,
            KnockContracts.API.V1.Providers.MsTeams.AuthCheck.Request.GetQuery(msTeamsTenantObject: msTeamsTenantObject)
        )
    }
}
