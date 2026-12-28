public import Knock_Types

extension Knock.Path.V1.Messages.Batch {
    public struct Content: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Messages.Batch {
    public var content: Knock.Path.V1.Messages.Batch.Content { .init(contract: contract) }
}

extension Knock.Path.V1.Messages.Batch.Content {
    public func list(messageIds: [String]) async throws(Knock.Failure) -> [Knock.MessageContents] {
        try await self.contract.v1.messages.batch.content.list(KnockContracts.API.V1.Messages.Batch.Content.Request.ListQuery(messageIds: messageIds))
    }
}
