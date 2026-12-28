public import Knock_Types

extension Knock.Path.V1.User {
    public struct Feeds: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User {
    public var feeds: Knock.Path.V1.User.Feeds { .init(contract: contract, userId: userId) }
}
