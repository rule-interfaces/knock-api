public import Knock_Types

extension Knock.Path.V1.Messages.Batch {
    public struct Archived: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Messages.Batch {
    public var archived: Knock.Path.V1.Messages.Batch.Archived { .init(contract: contract) }
}

extension Knock.Path.V1.Messages.Batch.Archived {
    public func mark(messageIds: [String]) async throws(Knock.Failure) -> [KnockContracts.API.V1.Messages.Batch.Archived.Reply.Mark] {
        try await self.contract.v1.messages.batch.archived.mark(KnockContracts.API.V1.Messages.Batch.Archived.Request.Mark(messageIds: messageIds))
    }
}
