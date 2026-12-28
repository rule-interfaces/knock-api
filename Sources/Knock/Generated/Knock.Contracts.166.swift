public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1.User.ChannelData {
    public struct Item: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Path.V1.User.ChannelData {
    public func callAsFunction(_ channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Knock.Path.V1.User.ChannelData.Item { .init(contract: contract, userId: userId, channelId: channelId) }
}

extension Knock.Path.V1.User.ChannelData.Item {
    public func get() async throws(Knock.Failure) -> Knock.ChannelData { try await self.contract.v1.users.channelData.get(userId: self.userId, channelId: self.channelId) }

    public func set(data: KnockContracts.API.V1.Users.ChannelData.Request.Set.Data) async throws(Knock.Failure) -> Knock.ChannelData {
        try await self.contract.v1.users.channelData.set(userId: self.userId, channelId: self.channelId, KnockContracts.API.V1.Users.ChannelData.Request.Set(data: data))
    }

    public func unset() async throws(Knock.Failure) { try await self.contract.v1.users.channelData.unset(userId: self.userId, channelId: self.channelId) }
}
