public import Coder
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1.Object {
    public struct Messages: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
        package let objectId: String
    }
}

extension Knock.Path.V1.Object {
    public var messages: Knock.Path.V1.Object.Messages { .init(contract: contract, collection: collection, objectId: objectId) }
}

extension Knock.Path.V1.Object.Messages {
    public func list(
        after: String? = nil,
        before: String? = nil,
        pageSize: Int64? = nil,
        tenant: String? = nil,
        channelId: String? = nil,
        status: [KnockContracts.API.V1.Objects.Messages.Request.ListQuery.Status]? = nil,
        engagementStatus: [KnockContracts.API.V1.Objects.Messages.Request.ListQuery.EngagementStatus]? = nil,
        messageIds: [String]? = nil,
        workflowCategories: [String]? = nil,
        source: String? = nil,
        workflowRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        workflowRecipientRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        triggerData: String? = nil,
        insertedAtGt: String? = nil,
        insertedAtGte: String? = nil,
        insertedAtLt: String? = nil,
        insertedAtLte: String? = nil
    ) async throws(Knock.Failure) -> Knock.ListMessagesResponse {
        try await self.contract.v1.objects.messages.list(
            collection: self.collection,
            objectId: self.objectId,
            KnockContracts.API.V1.Objects.Messages.Request.ListQuery(
                after: after,
                before: before,
                pageSize: pageSize,
                tenant: tenant,
                channelId: channelId,
                status: status,
                engagementStatus: engagementStatus,
                messageIds: messageIds,
                workflowCategories: workflowCategories,
                source: source,
                workflowRunId: workflowRunId,
                workflowRecipientRunId: workflowRecipientRunId,
                triggerData: triggerData,
                insertedAtGt: insertedAtGt,
                insertedAtGte: insertedAtGte,
                insertedAtLt: insertedAtLt,
                insertedAtLte: insertedAtLte
            )
        )
    }
}
