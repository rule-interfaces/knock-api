public import Coder
public import IETF_RFC_3339
public import Knock_Management_Contracts_1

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
        environment: String? = nil,
        branch: String? = nil,
        sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Send.Reply.CallAsFunction {
        try await self.contract.v1.broadcasts.send(
            broadcastKey: self.broadcastKey,
            KnockManagementContracts1.V1.Broadcasts.Send.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Broadcasts.Send.RequestValues.CallAsFunction(sendAt: sendAt)
        )
    }
}
