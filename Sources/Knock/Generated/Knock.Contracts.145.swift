public import Knock_Types

extension Knock.Path.V1.User {
    public struct Guides: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User {
    public var guides: Knock.Path.V1.User.Guides { .init(contract: contract, userId: userId) }
}
