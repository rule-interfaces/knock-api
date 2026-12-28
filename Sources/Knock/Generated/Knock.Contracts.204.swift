public import Knock_Types

extension Knock.Path.V1.Message {
    public struct Archived: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1.Message {
    public var archived: Knock.Path.V1.Message.Archived { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message.Archived {
    public func mark() async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Archived.Reply.Mark { try await self.contract.v1.messages.archived.mark(messageId: self.messageId) }

    public func delete() async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Archived.Reply.Delete { try await self.contract.v1.messages.archived.delete(messageId: self.messageId) }
}
