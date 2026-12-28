public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Broadcast {
    public struct Unarchive: Sendable {
        package let contract: KnockManagementContracts.API
        package let broadcastKey: String
    }
}

extension Knock.Management.Path.V1.Broadcast {
    public var unarchive: Knock.Management.Path.V1.Broadcast.Unarchive { .init(contract: contract, broadcastKey: broadcastKey) }
}

extension Knock.Management.Path.V1.Broadcast.Unarchive {
    public func callAsFunction(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Unarchive.Reply.CallAsFunction {
        try await self.contract.v1.broadcasts.unarchive(
            broadcastKey: self.broadcastKey,
            KnockManagementContracts1.V1.Broadcasts.Unarchive.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch)
        )
    }
}
