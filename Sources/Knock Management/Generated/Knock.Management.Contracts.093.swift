public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.Broadcast {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let broadcastKey: String
    }
}

extension Knock.Management.Path.V1.Broadcast {
    public var validate: Knock.Management.Path.V1.Broadcast.Validate { .init(contract: contract, broadcastKey: broadcastKey) }
}

extension Knock.Management.Path.V1.Broadcast.Validate {
    public func callAsFunction(
        broadcast: Knock.Management.BroadcastRequest,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Validate.Reply.CallAsFunction {
        try await self.contract.v1.broadcasts.validate(
            broadcastKey: self.broadcastKey,
            KnockManagementContracts1.V1.Broadcasts.Validate.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Broadcasts.Validate.RequestValues.CallAsFunction(broadcast: broadcast)
        )
    }
}
