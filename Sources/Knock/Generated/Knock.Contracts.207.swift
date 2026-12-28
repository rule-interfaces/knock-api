public import Knock_Types

extension Knock.Path.V1.Message {
    public struct Read: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1.Message {
    public var read: Knock.Path.V1.Message.Read { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message.Read {
    public func mark() async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Read.Reply.Mark { try await self.contract.v1.messages.read.mark(messageId: self.messageId) }

    public func delete() async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Read.Reply.Delete { try await self.contract.v1.messages.read.delete(messageId: self.messageId) }
}
