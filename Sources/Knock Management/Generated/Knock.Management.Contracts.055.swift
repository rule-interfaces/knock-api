public import Coder
public import IETF_RFC_3339
public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1.Analytics {
    public struct Messages: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.Analytics {
    public var messages: Knock.Management.Path.V1.Analytics.Messages { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Analytics.Messages {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timezone: String? = nil,
        workflow: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Workflow? = nil,
        broadcast: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Broadcast? = nil,
        guide: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Guide? = nil,
        channel: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Channel? = nil,
        channelType: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType? = nil,
        tenant: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Tenant? = nil,
        deliveryStatus: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.MessageAnalytics {
        try await self.contract.v1.analytics.messages.get(
            KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery(
                environment: environment,
                branch: branch,
                startingAt: startingAt,
                endingAt: endingAt,
                timezone: timezone,
                workflow: workflow,
                broadcast: broadcast,
                guide: guide,
                channel: channel,
                channelType: channelType,
                tenant: tenant,
                deliveryStatus: deliveryStatus
            )
        )
    }
}
