public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1.Channel {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let channelKey: String
    }
}

extension Knock.Management.Path.V1.Channel {
    public var validate: Knock.Management.Path.V1.Channel.Validate { .init(contract: contract, channelKey: channelKey) }
}

extension Knock.Management.Path.V1.Channel.Validate {
    public func replace(channel: Knock.Management.ChannelRequest) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Channels.Validate.Reply.Replace {
        try await self.contract.v1.channels.validate.replace(channelKey: self.channelKey, KnockManagementContracts2.V1.Channels.Validate.Request.Replace(channel: channel))
    }
}
