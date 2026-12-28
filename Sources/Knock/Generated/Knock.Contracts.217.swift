public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Knock_Types

extension Knock.Path.V1.Channel.Messages {
    public struct Action: Sendable {
        package let contract: KnockContracts.API
        package let channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let action: String
    }
}

extension Knock.Path.V1.Channel.Messages {
    public func action(_ action: String) -> Knock.Path.V1.Channel.Messages.Action { .init(contract: contract, channelId: channelId, action: action) }
}

extension Knock.Path.V1.Channel.Messages.Action {
    public func update(
        archived: KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.Archived? = nil,
        deliveryStatus: KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.DeliveryStatus? = nil,
        engagementStatus: KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.EngagementStatus? = nil,
        hasTenant: Bool? = nil,
        newerThan: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        olderThan: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        recipientIds: [String]? = nil,
        tenants: [String]? = nil,
        triggerData: String? = nil,
        workflows: [String]? = nil
    ) async throws(Knock.Failure) -> Knock.BulkOperation {
        try await self.contract.v1.channels.messages.bulk.update(
            channelId: self.channelId,
            action: self.action,
            KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update(
                archived: archived,
                deliveryStatus: deliveryStatus,
                engagementStatus: engagementStatus,
                hasTenant: hasTenant,
                newerThan: newerThan,
                olderThan: olderThan,
                recipientIds: recipientIds,
                tenants: tenants,
                triggerData: triggerData,
                workflows: workflows
            )
        )
    }
}
