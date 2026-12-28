public import Knock_Types

extension Knock.Path.V1.Message {
    public struct Content: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1.Message {
    public var content: Knock.Path.V1.Message.Content { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message.Content {
    public func get() async throws(Knock.Failure) -> Knock.MessageContents { try await self.contract.v1.messages.content.get(messageId: self.messageId) }
}
