public import Knock_Types

extension Knock.Path.V1.User.PreferenceCenter {
    public struct Config: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User.PreferenceCenter {
    public var config: Knock.Path.V1.User.PreferenceCenter.Config { .init(contract: contract, userId: userId) }
}

extension Knock.Path.V1.User.PreferenceCenter.Config {
    public func get() async throws(Knock.Failure) -> Knock.PreferenceCenterConfigWithMetadata { try await self.contract.v1.users.preferenceCenter.config.get(userId: self.userId) }
}
