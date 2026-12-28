public import Knock_Types

extension Knock.Path.V1.User.Preference {
    public struct ChannelType: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let id: String
        package let type: String
    }
}

extension Knock.Path.V1.User.Preference {
    public func channelType(_ type: String) -> Knock.Path.V1.User.Preference.ChannelType { .init(contract: contract, userId: userId, id: id, type: type) }
}

extension Knock.Path.V1.User.Preference.ChannelType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update() async throws(Knock.Failure) -> Knock.PreferenceSet { try await self.contract.v1.users.preferences.channelTypes.update(userId: self.userId, id: self.id, type: self.type) }
}
