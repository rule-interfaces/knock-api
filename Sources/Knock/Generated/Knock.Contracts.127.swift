public import Knock_Types

extension Knock.Path.V1.Providers.Slack {
    public struct Item: Sendable {
        package let contract: KnockContracts.API
        package let channelId: String
    }
}

extension Knock.Path.V1.Providers.Slack {
    public func callAsFunction(_ channelId: String) -> Knock.Path.V1.Providers.Slack.Item { .init(contract: contract, channelId: channelId) }
}
