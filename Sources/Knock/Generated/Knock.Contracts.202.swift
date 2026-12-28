public import Knock_Types

extension Knock.Path.V1.Message {
    public struct Activities: Sendable {
        package let contract: KnockContracts.API
        package let messageId: String
    }
}

extension Knock.Path.V1.Message {
    public var activities: Knock.Path.V1.Message.Activities { .init(contract: contract, messageId: messageId) }
}

extension Knock.Path.V1.Message.Activities {
    public func list(triggerData: String? = nil, after: String? = nil, before: String? = nil, pageSize: Int64? = nil) async throws(Knock.Failure) -> Knock.ListActivitiesResponse {
        try await self.contract.v1.messages.activities.list(
            messageId: self.messageId,
            KnockContracts.API.V1.Messages.Activities.Request.ListQuery(triggerData: triggerData, after: after, before: before, pageSize: pageSize)
        )
    }
}
