public import Knock_Types

extension Knock.Path.V1.Providers.MsTeams {
    public struct Item: Sendable {
        package let contract: KnockContracts.API
        package let channelId: String
    }
}

extension Knock.Path.V1.Providers.MsTeams {
    public func callAsFunction(_ channelId: String) -> Knock.Path.V1.Providers.MsTeams.Item { .init(contract: contract, channelId: channelId) }
}
