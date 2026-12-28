public import Knock_Types

extension Knock.Path.V1.Message {
    public struct DeliveryLogs: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1.Message {
    public var deliveryLogs: Knock.Path.V1.Message.DeliveryLogs { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message.DeliveryLogs {
    public func list(after: String? = nil, before: String? = nil, pageSize: Int64? = nil) async throws(Knock.Failure) -> Knock.ListMessageDeliveryLogsResponse {
        try await self.contract.v1.messages.deliveryLogs.list(
            messageId: self.messageId,
            KnockContracts.API.V1.Messages.DeliveryLogs.Request.ListQuery(after: after, before: before, pageSize: pageSize)
        )
    }
}
