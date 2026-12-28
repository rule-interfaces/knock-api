public import JSON
public import Knock_Types

extension Knock.Path.V1.Message {
    public struct Interacted: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1.Message {
    public var interacted: Knock.Path.V1.Message.Interacted { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message.Interacted {
    public func mark(metadata: JSON? = nil) async throws(Knock.Failure) -> KnockContracts.API.V1.Messages.Interacted.Reply.Mark {
        try await self.contract.v1.messages.interacted.mark(messageId: self.messageId, KnockContracts.API.V1.Messages.Interacted.Request.Mark(metadata: metadata))
    }
}
