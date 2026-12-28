public import Knock_Types

extension Knock.Path.V1.Message {
    public struct Unarchived: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1.Message {
    public var unarchived: Knock.Path.V1.Message.Unarchived { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message.Unarchived {
    public func delete() async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Unarchived.Reply.Delete { try await self.contract.v1.messages.unarchived.delete(messageId: self.messageId) }
}
