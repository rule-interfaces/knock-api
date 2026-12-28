public import Knock_Types

extension Knock.Path.V1.Providers.Slack.Item {
    public struct Channels: Sendable {
        package let contract: KnockContracts.API
        package let channelId: String
    }
}

extension Knock.Path.V1.Providers.Slack.Item {
    public var channels: Knock.Path.V1.Providers.Slack.Item.Channels { .init(contract: contract, channelId: channelId) }
}

extension Knock.Path.V1.Providers.Slack.Item.Channels {
    public func list(
        accessTokenObject: String,
        queryOptionsCursor: String? = nil,
        queryOptionsLimit: Int64? = nil,
        queryOptionsExcludeArchived: Bool? = nil,
        queryOptionsTypes: String? = nil,
        queryOptionsTeamId: String? = nil
    ) async throws(Knock.Failure) -> Knock.ChannelsForSlackProviderResponse {
        try await self.contract.v1.providers.slack.channels.list(
            channelId: self.channelId,
            KnockContracts.API.V1.Providers.Slack.Channels.Request.ListQuery(
                accessTokenObject: accessTokenObject,
                queryOptionsCursor: queryOptionsCursor,
                queryOptionsLimit: queryOptionsLimit,
                queryOptionsExcludeArchived: queryOptionsExcludeArchived,
                queryOptionsTypes: queryOptionsTypes,
                queryOptionsTeamId: queryOptionsTeamId
            )
        )
    }
}
