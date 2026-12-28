public import Knock_Types

extension Knock.Path.V1.User.Guides {
    public struct Messages: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
    }
}

extension Knock.Path.V1.User.Guides {
    public var messages: Knock.Path.V1.User.Guides.Messages { .init(contract: contract, userId: userId) }
}
