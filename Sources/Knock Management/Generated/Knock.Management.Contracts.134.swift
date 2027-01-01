public import JSON
public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct Channel: Sendable {
        package let contract: KnockManagementContracts.API
        package let channelKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func channel(_ channelKey: String) -> Knock.Management.Path.V1.Channel { .init(contract: contract, channelKey: channelKey) }
}

extension Knock.Management.Path.V1.Channel {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.Channel { try await self.contract.v1.channels.get(channelKey: self.channelKey) }

    public func replace(channel: Knock.Management.ChannelRequest) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Channels.Reply.Replace {
        try await self.contract.v1.channels.replace(channelKey: self.channelKey, KnockManagementContracts2.V1.Channels.Request.Replace(channel: channel))
    }

    public func delete() async throws(Knock.Management.Failure) -> JSON { try await self.contract.v1.channels.delete(channelKey: self.channelKey) }
}
