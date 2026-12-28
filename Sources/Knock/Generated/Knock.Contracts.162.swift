public import Knock_Types

extension Knock.Path.V1.User {
    public struct PreferenceCenter: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User {
    public var preferenceCenter: Knock.Path.V1.User.PreferenceCenter { .init(contract: contract, userId: userId) }
}
