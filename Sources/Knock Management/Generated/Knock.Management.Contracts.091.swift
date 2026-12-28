public import Knock_Management_Contracts_1
public import Knock_Management_Types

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
        _ query: KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> Knock.Management.BroadcastRunResponse {
        try await self.contract.v1.broadcasts.run(broadcastKey: self.broadcastKey, query, request)
    }
}
