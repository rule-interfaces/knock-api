public import Knock_Types

extension Knock.Path.V1.User {
    public struct ChannelData: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User {
    public var channelData: Knock.Path.V1.User.ChannelData { .init(contract: contract, userId: userId) }
}
