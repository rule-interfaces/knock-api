public import Knock_Types

extension Knock.Path.V1.User {
    public struct Preference: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let id: String
    }
}

extension Knock.Path.V1.User {
    public func preference(_ id: String) -> Knock.Path.V1.User.Preference { .init(contract: contract, userId: userId, id: id) }
}

extension Knock.Path.V1.User.Preference {
    public func get(tenant: String? = nil) async throws(Knock.Failure) -> Knock.PreferenceSet {
        try await self.contract.v1.users.preferences.get(userId: self.userId, id: self.id, KnockContracts.API.V1.Users.Preferences.Request.GetQuery(tenant: tenant))
    }

    public func update(
        persistenceStrategy: KnockContracts.API.V1.Users.Preferences.Request.Update.PersistenceStrategy? = nil,
        categories: KnockContracts.API.V1.Users.Preferences.Request.Update.Categories? = nil,
        channelTypes: KnockContracts.API.V1.Users.Preferences.Request.Update.ChannelTypes? = nil,
        channels: KnockContracts.API.V1.Users.Preferences.Request.Update.Channels? = nil,
        commercialSubscribed: KnockContracts.API.V1.Users.Preferences.Request.Update.CommercialSubscribed? = nil,
        workflows: KnockContracts.API.V1.Users.Preferences.Request.Update.Workflows? = nil
    ) async throws(Knock.Failure) -> Knock.PreferenceSet {
        try await self.contract.v1.users.preferences.update(
            userId: self.userId,
            id: self.id,
            KnockContracts.API.V1.Users.Preferences.Request.Update(
                persistenceStrategy: persistenceStrategy,
                categories: categories,
                channelTypes: channelTypes,
                channels: channels,
                commercialSubscribed: commercialSubscribed,
                workflows: workflows
            )
        )
    }

    public func delete() async throws(Knock.Failure) { try await self.contract.v1.users.preferences.delete(userId: self.userId, id: self.id) }
}
