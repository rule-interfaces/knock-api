public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Broadcast {
    public struct Send: Sendable {
        package let contract: KnockManagementContracts.API
        package let broadcastKey: String
    }
}

extension Knock.Management.Path.V1.Broadcast {
    public var send: Knock.Management.Path.V1.Broadcast.Send { .init(contract: contract, broadcastKey: broadcastKey) }
}

extension Knock.Management.Path.V1.Broadcast.Send {
    public func callAsFunction(
        _ query: KnockManagementContracts1.V1.Broadcasts.Send.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts1.V1.Broadcasts.Send.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Send.Reply.CallAsFunction {
        try await self.contract.v1.broadcasts.send(broadcastKey: self.broadcastKey, query, request)
    }
}
