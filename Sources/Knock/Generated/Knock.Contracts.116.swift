public import Knock_Types

extension Knock.Path.V1.Messages.Batch {
    public struct Seen: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Messages.Batch {
    public var seen: Knock.Path.V1.Messages.Batch.Seen { .init(contract: contract) }
}

extension Knock.Path.V1.Messages.Batch.Seen {
    public func mark(messageIds: [String]) async throws(Knock.Failure) -> [KnockContracts.API.V1.Messages.Batch.Seen.Reply.Mark] {
        try await self.contract.v1.messages.batch.seen.mark(KnockContracts.API.V1.Messages.Batch.Seen.Request.Mark(messageIds: messageIds))
    }
}
