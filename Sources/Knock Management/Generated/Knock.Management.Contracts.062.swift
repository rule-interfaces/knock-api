public import Coder
public import IETF_RFC_9562
public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.Broadcast {
    public struct Run: Sendable {
        package let contract: KnockManagementContracts.API
        package let broadcastKey: String
    }
}

extension Knock.Management.Path.V1.Broadcast {
    public var run: Knock.Management.Path.V1.Broadcast.Run { .init(contract: contract, broadcastKey: broadcastKey) }
}

extension Knock.Management.Path.V1.Broadcast.Run {
    public func callAsFunction(
        recipient: KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction.Recipient,
        environment: String? = nil,
        branch: String? = nil,
        settings: KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction.Settings? = nil,
        stepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        stepRef: String? = nil,
        tenant: String? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.BroadcastRunResponse {
        try await self.contract.v1.broadcasts.run(
            broadcastKey: self.broadcastKey,
            KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction(recipient: recipient, settings: settings, stepId: stepId, stepRef: stepRef, tenant: tenant)
        )
    }
}
