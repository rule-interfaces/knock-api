public import Knock_Types

extension Knock.Path.V1.Message {
    public struct Events: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1.Message {
    public var events: Knock.Path.V1.Message.Events { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message.Events {
    public func list(after: String? = nil, before: String? = nil, pageSize: Int64? = nil) async throws(Knock.Failure) -> Knock.ListMessageEventsResponse {
        try await self.contract.v1.messages.events.list(messageId: self.messageId, KnockContracts.API.V1.Messages.Events.Request.ListQuery(after: after, before: before, pageSize: pageSize))
    }
}
