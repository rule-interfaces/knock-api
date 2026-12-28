public import Knock_Types

extension Knock.Path.V1.Message {
    public struct Unread: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1.Message {
    public var unread: Knock.Path.V1.Message.Unread { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message.Unread {
    public func delete() async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Unread.Reply.Delete { try await self.contract.v1.messages.unread.delete(messageId: self.messageId) }
}
