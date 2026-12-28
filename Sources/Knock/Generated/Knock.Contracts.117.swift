public import Knock_Types

extension Knock.Path.V1.Messages.Batch {
    public struct Read: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Messages.Batch {
    public var read: Knock.Path.V1.Messages.Batch.Read { .init(contract: contract) }
}

extension Knock.Path.V1.Messages.Batch.Read {
    public func mark(messageIds: [String]) async throws(Knock.Failure) -> [KnockContracts.API.V1.Messages.Batch.Read.Reply.Mark] {
        try await self.contract.v1.messages.batch.read.mark(KnockContracts.API.V1.Messages.Batch.Read.Request.Mark(messageIds: messageIds))
    }
}
