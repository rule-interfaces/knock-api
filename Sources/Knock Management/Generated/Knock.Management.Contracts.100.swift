public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.MessageType {
    public struct Discard: Sendable {
        package let contract: KnockManagementContracts.API
        package let messageTypeKey: String
    }
}

extension Knock.Management.Path.V1.MessageType {
    public var discard: Knock.Management.Path.V1.MessageType.Discard { .init(contract: contract, messageTypeKey: messageTypeKey) }
}

extension Knock.Management.Path.V1.MessageType.Discard {
    public func replace(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Discard.Reply.Replace {
        try await self.contract.v1.messageTypes.discard.replace(
            messageTypeKey: self.messageTypeKey,
            KnockManagementContracts1.V1.MessageTypes.Discard.Request.ReplaceQuery(environment: environment, branch: branch)
        )
    }
}
