import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Broadcast {
    public struct Analytics: Sendable {
        package let contract: KnockManagementContracts.API
        package let broadcastKey: String
    }
}

extension Knock.Management.Path.V1.Broadcast {
    public var analytics: Knock.Management.Path.V1.Broadcast.Analytics { .init(contract: contract, broadcastKey: broadcastKey) }
}

extension Knock.Management.Path.V1.Broadcast.Analytics {
    public func get(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.BroadcastAnalytics {
        try await self.contract.v1.broadcasts.analytics.get(
            broadcastKey: self.broadcastKey,
            KnockManagementContracts1.V1.Broadcasts.Analytics.Request.GetQuery(environment: environment, branch: branch)
        )
    }
}
