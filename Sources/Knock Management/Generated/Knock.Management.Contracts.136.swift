public import Coder
public import IETF_RFC_3339
import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Channel {
    public struct Analytics: Sendable {
        package let contract: KnockManagementContracts.API
        package let channelKey: String
    }
}

extension Knock.Management.Path.V1.Channel {
    public var analytics: Knock.Management.Path.V1.Channel.Analytics { .init(contract: contract, channelKey: channelKey) }
}

extension Knock.Management.Path.V1.Channel.Analytics {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.ChannelAnalytics {
        try await self.contract.v1.channels.analytics.get(
            channelKey: self.channelKey,
            KnockManagementContracts2.V1.Channels.Analytics.Request.GetQuery(environment: environment, branch: branch, startingAt: startingAt, endingAt: endingAt)
        )
    }
}
