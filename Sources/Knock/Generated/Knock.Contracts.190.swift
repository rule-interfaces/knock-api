public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1.Object {
    public struct Channel: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
        package let objectId: String
        package let channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Path.V1.Object {
    public func channel(_ channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Knock.Path.V1.Object.Channel {
        .init(contract: contract, collection: collection, objectId: objectId, channelId: channelId)
    }
}

extension Knock.Path.V1.Object.Channel {
    public func get() async throws(Knock.Failure) -> Knock.ChannelData {
        try await self.contract.v1.objects.channelData.get(collection: self.collection, objectId: self.objectId, channelId: self.channelId)
    }

    public func set(data: KnockContracts.API.V1.Objects.ChannelData.Request.Set.Data) async throws(Knock.Failure) -> Knock.ChannelData {
        try await self.contract.v1.objects.channelData.set(
            collection: self.collection,
            objectId: self.objectId,
            channelId: self.channelId,
            KnockContracts.API.V1.Objects.ChannelData.Request.Set(data: data)
        )
    }

    public func unset() async throws(Knock.Failure) { try await self.contract.v1.objects.channelData.unset(collection: self.collection, objectId: self.objectId, channelId: self.channelId) }
}
