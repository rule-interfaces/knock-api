public import Knock_Types

extension Knock.Path.V1.Object.Preference {
    public struct ChannelTypes: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
        package let objectId: String
        package let id: String
    }
}

extension Knock.Path.V1.Object.Preference {
    public var channelTypes: Knock.Path.V1.Object.Preference.ChannelTypes { .init(contract: contract, collection: collection, objectId: objectId, id: id) }
}

extension Knock.Path.V1.Object.Preference.ChannelTypes {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update() async throws(Knock.Failure) -> Knock.PreferenceSet {
        try await self.contract.v1.objects.preferences.channelTypes.update(collection: self.collection, objectId: self.objectId, id: self.id)
    }
}
