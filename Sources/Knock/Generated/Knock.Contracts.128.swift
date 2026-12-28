public import Knock_Types

extension Knock.Path.V1.Providers.Slack.Item {
    public struct RevokeAccess: Sendable {
        package let contract: KnockContracts.API
        package let channelId: String
    }
}

extension Knock.Path.V1.Providers.Slack.Item {
    public var revokeAccess: Knock.Path.V1.Providers.Slack.Item.RevokeAccess { .init(contract: contract, channelId: channelId) }
}

extension Knock.Path.V1.Providers.Slack.Item.RevokeAccess {
    public func callAsFunction(accessTokenObject: String) async throws(Knock.Failure) -> KnockContracts.API.V1.Providers.Slack.RevokeAccess.Reply.CallAsFunction {
        try await self.contract.v1.providers.slack.revokeAccess(
            channelId: self.channelId,
            KnockContracts.API.V1.Providers.Slack.RevokeAccess.RequestValues.CallAsFunctionQuery(accessTokenObject: accessTokenObject)
        )
    }
}
