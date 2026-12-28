public import Knock_Types

extension Knock.Path.V1.Providers.Slack.Item {
    public struct AuthCheck: Sendable {
        package let contract: KnockContracts.API
        package let channelId: String
    }
}

extension Knock.Path.V1.Providers.Slack.Item {
    public var authCheck: Knock.Path.V1.Providers.Slack.Item.AuthCheck { .init(contract: contract, channelId: channelId) }
}

extension Knock.Path.V1.Providers.Slack.Item.AuthCheck {
    public func get(accessTokenObject: String) async throws(Knock.Failure) -> Knock.SlackAuthCheckResponse {
        try await self.contract.v1.providers.slack.authCheck.get(channelId: self.channelId, KnockContracts.API.V1.Providers.Slack.AuthCheck.Request.GetQuery(accessTokenObject: accessTokenObject))
    }
}
