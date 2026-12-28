public import Knock_Types

extension Knock.Path.V1.Messages.Batch {
    public struct Unread: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Messages.Batch {
    public var unread: Knock.Path.V1.Messages.Batch.Unread { .init(contract: contract) }
}

extension Knock.Path.V1.Messages.Batch.Unread {
    public func mark(messageIds: [String]) async throws(Knock.Failure) -> [KnockContracts.API.V1.Messages.Batch.Unread.Reply.Mark] {
        try await self.contract.v1.messages.batch.unread.mark(KnockContracts.API.V1.Messages.Batch.Unread.Request.Mark(messageIds: messageIds))
    }
}
