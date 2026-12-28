public import Knock_Types

extension Knock.Path.V1.Message {
    public struct Seen: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1.Message {
    public var seen: Knock.Path.V1.Message.Seen { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message.Seen {
    public func mark() async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Seen.Reply.Mark { try await self.contract.v1.messages.seen.mark(messageId: self.messageId) }

    public func delete() async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Seen.Reply.Delete { try await self.contract.v1.messages.seen.delete(messageId: self.messageId) }
}
