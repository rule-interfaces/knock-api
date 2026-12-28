public import Knock_Types

extension Knock.Path.V1.Message {
    public struct Unseen: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1.Message {
    public var unseen: Knock.Path.V1.Message.Unseen { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message.Unseen {
    public func delete() async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Unseen.Reply.Delete { try await self.contract.v1.messages.unseen.delete(messageId: self.messageId) }
}
