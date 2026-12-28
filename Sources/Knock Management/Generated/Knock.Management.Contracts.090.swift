public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Broadcast {
    public struct Cancel: Sendable {
        package let contract: KnockManagementContracts.API
        package let broadcastKey: String
    }
}

extension Knock.Management.Path.V1.Broadcast {
    public var cancel: Knock.Management.Path.V1.Broadcast.Cancel { .init(contract: contract, broadcastKey: broadcastKey) }
}

extension Knock.Management.Path.V1.Broadcast.Cancel {
    public func callAsFunction(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Cancel.Reply.CallAsFunction {
        try await self.contract.v1.broadcasts.cancel(
            broadcastKey: self.broadcastKey,
            KnockManagementContracts1.V1.Broadcasts.Cancel.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch)
        )
    }
}
