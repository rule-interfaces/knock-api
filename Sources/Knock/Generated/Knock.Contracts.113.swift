public import JSON
public import Knock_Types

extension Knock.Path.V1.Messages.Batch {
    public struct Interacted: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Messages.Batch {
    public var interacted: Knock.Path.V1.Messages.Batch.Interacted { .init(contract: contract) }
}

extension Knock.Path.V1.Messages.Batch.Interacted {
    public func mark(messageIds: [String], metadata: JSON? = nil) async throws(Knock.Failure) -> [KnockContracts.API.V1.Messages.Batch.Interacted.Reply.Mark] {
        try await self.contract.v1.messages.batch.interacted.mark(KnockContracts.API.V1.Messages.Batch.Interacted.Request.Mark(messageIds: messageIds, metadata: metadata))
    }
}
