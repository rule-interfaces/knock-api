public import Knock_Types

extension Knock.Path.V1.Object {
    public struct Preference: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
        package let objectId: String
        package let id: String
    }
}

extension Knock.Path.V1.Object {
    public func preference(_ id: String) -> Knock.Path.V1.Object.Preference { .init(contract: contract, collection: collection, objectId: objectId, id: id) }
}

extension Knock.Path.V1.Object.Preference {
    public func get() async throws(Knock.Failure) -> Knock.PreferenceSet { try await self.contract.v1.objects.preferences.get(collection: self.collection, objectId: self.objectId, id: self.id) }

    public func update(
        persistenceStrategy: KnockContracts.API.V1.Objects.Preferences.Request.Update.PersistenceStrategy? = nil,
        categories: KnockContracts.API.V1.Objects.Preferences.Request.Update.Categories? = nil,
        channelTypes: KnockContracts.API.V1.Objects.Preferences.Request.Update.ChannelTypes? = nil,
        channels: KnockContracts.API.V1.Objects.Preferences.Request.Update.Channels? = nil,
        commercialSubscribed: KnockContracts.API.V1.Objects.Preferences.Request.Update.CommercialSubscribed? = nil,
        workflows: KnockContracts.API.V1.Objects.Preferences.Request.Update.Workflows? = nil
    ) async throws(Knock.Failure) -> Knock.PreferenceSet {
        try await self.contract.v1.objects.preferences.update(
            collection: self.collection,
            objectId: self.objectId,
            id: self.id,
            KnockContracts.API.V1.Objects.Preferences.Request.Update(
                persistenceStrategy: persistenceStrategy,
                categories: categories,
                channelTypes: channelTypes,
                channels: channels,
                commercialSubscribed: commercialSubscribed,
                workflows: workflows
            )
        )
    }

    public func delete() async throws(Knock.Failure) { try await self.contract.v1.objects.preferences.delete(collection: self.collection, objectId: self.objectId, id: self.id) }
}
