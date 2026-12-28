public import Knock_Types

extension Knock.Path.V1.User.Guides {
    public struct Engagements: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User.Guides {
    public var engagements: Knock.Path.V1.User.Guides.Engagements { .init(contract: contract, userId: userId) }
}
