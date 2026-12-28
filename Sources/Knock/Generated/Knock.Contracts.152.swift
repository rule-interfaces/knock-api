public import Knock_Types

extension Knock.Path.V1.User.Guides {
    public struct Message: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let messageId: String
    }
}

extension Knock.Path.V1.User.Guides {
    public func message(_ messageId: String) -> Knock.Path.V1.User.Guides.Message { .init(contract: contract, userId: userId, messageId: messageId) }
}
