public import JSON
public import Knock_Types

extension Knock.Path.V1 {
    public struct Object: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
        package let objectId: String
    }
}

extension Knock.Path.V1 {
    public func object(_ collection: String, _ objectId: String) -> Knock.Path.V1.Object { .init(contract: contract, collection: collection, objectId: objectId) }
}

extension Knock.Path.V1.Object {
    public func get() async throws(Knock.Failure) -> Knock.Object { try await self.contract.v1.objects.get(collection: self.collection, objectId: self.objectId) }

    public func set(
        channelData: [String: KnockContracts.API.V1.Objects.Request.Set.ChannelData]? = nil,
        locale: String? = nil,
        name: String? = nil,
        preferences: [String: Knock.PreferenceSetRequest]? = nil,
        timezone: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Knock.Failure) -> Knock.Object {
        try await self.contract.v1.objects.set(
            collection: self.collection,
            objectId: self.objectId,
            KnockContracts.API.V1.Objects.Request.Set(channelData: channelData, locale: locale, name: name, preferences: preferences, timezone: timezone, additional: additional)
        )
    }

    public func delete() async throws(Knock.Failure) { try await self.contract.v1.objects.delete(collection: self.collection, objectId: self.objectId) }
}
