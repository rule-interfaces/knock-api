public import Knock_Types

extension Knock.Path.V1.User.Preference {
    public struct Categories: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let id: String
    }
}

extension Knock.Path.V1.User.Preference {
    public var categories: Knock.Path.V1.User.Preference.Categories { .init(contract: contract, userId: userId, id: id) }
}

extension Knock.Path.V1.User.Preference.Categories {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update() async throws(Knock.Failure) -> Knock.PreferenceSet { try await self.contract.v1.users.preferences.categories.update(userId: self.userId, id: self.id) }
}
