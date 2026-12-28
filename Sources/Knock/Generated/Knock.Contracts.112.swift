public import Knock_Types

extension Knock.Path.V1.Messages.Batch {
    public struct Unarchived: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Messages.Batch {
    public var unarchived: Knock.Path.V1.Messages.Batch.Unarchived { .init(contract: contract) }
}

extension Knock.Path.V1.Messages.Batch.Unarchived {
    public func mark(messageIds: [String]) async throws(Knock.Failure) -> [KnockContracts.API.V1.Messages.Batch.Unarchived.Reply.Mark] {
        try await self.contract.v1.messages.batch.unarchived.mark(KnockContracts.API.V1.Messages.Batch.Unarchived.Request.Mark(messageIds: messageIds))
    }
}
