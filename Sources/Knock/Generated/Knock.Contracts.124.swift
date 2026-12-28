public import Knock_Types

extension Knock.Path.V1.Providers.MsTeams.Item {
    public struct RevokeAccess: Sendable {
        package let contract: KnockContracts.API
        package let channelId: String
    }
}

extension Knock.Path.V1.Providers.MsTeams.Item {
    public var revokeAccess: Knock.Path.V1.Providers.MsTeams.Item.RevokeAccess { .init(contract: contract, channelId: channelId) }
}

extension Knock.Path.V1.Providers.MsTeams.Item.RevokeAccess {
    public func callAsFunction(msTeamsTenantObject: String) async throws(Knock.Failure) -> KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.Reply.CallAsFunction {
        try await self.contract.v1.providers.msTeams.revokeAccess(
            channelId: self.channelId,
            KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.RequestValues.CallAsFunctionQuery(msTeamsTenantObject: msTeamsTenantObject)
        )
    }
}
