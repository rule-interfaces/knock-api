public import Knock_Types

extension Knock.Path.V1.User {
    public struct Preferences: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User {
    public var preferences: Knock.Path.V1.User.Preferences { .init(contract: contract, userId: userId) }
}

extension Knock.Path.V1.User.Preferences {
    public func list() async throws(Knock.Failure) -> [Knock.PreferenceSet] { try await self.contract.v1.users.preferences.list(userId: self.userId) }
}
