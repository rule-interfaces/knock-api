public import Knock_Types

extension Knock.Path.V1.Messages.Batch {
    public struct Unseen: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Messages.Batch {
    public var unseen: Knock.Path.V1.Messages.Batch.Unseen { .init(contract: contract) }
}

extension Knock.Path.V1.Messages.Batch.Unseen {
    public func mark(messageIds: [String]) async throws(Knock.Failure) -> [KnockContracts.API.V1.Messages.Batch.Unseen.Reply.Mark] {
        try await self.contract.v1.messages.batch.unseen.mark(KnockContracts.API.V1.Messages.Batch.Unseen.Request.Mark(messageIds: messageIds))
    }
}
