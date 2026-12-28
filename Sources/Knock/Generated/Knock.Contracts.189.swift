public import Knock_Types

extension Knock.Path.V1.Object.Preference {
    public struct ChannelType: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
        package let objectId: String
        package let id: String
        package let type: String
    }
}

extension Knock.Path.V1.Object.Preference {
    public func channelType(_ type: String) -> Knock.Path.V1.Object.Preference.ChannelType { .init(contract: contract, collection: collection, objectId: objectId, id: id, type: type) }
}

extension Knock.Path.V1.Object.Preference.ChannelType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update() async throws(Knock.Failure) -> Knock.PreferenceSet {
        try await self.contract.v1.objects.preferences.channelTypes.update(collection: self.collection, objectId: self.objectId, id: self.id, type: self.type)
    }
}
