public import Knock_Types

extension Knock.Path.V1.Users {
    public struct Bulk: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Users {
    public var bulk: Knock.Path.V1.Users.Bulk { .init(contract: contract) }
}
