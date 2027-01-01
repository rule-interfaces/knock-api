public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.MessageType {
    public struct Unarchive: Sendable {
        package let contract: KnockManagementContracts.API
        package let messageTypeKey: String
    }
}

extension Knock.Management.Path.V1.MessageType {
    public var unarchive: Knock.Management.Path.V1.MessageType.Unarchive { .init(contract: contract, messageTypeKey: messageTypeKey) }
}

extension Knock.Management.Path.V1.MessageType.Unarchive {
    public func replace(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Unarchive.Reply.Replace {
        try await self.contract.v1.messageTypes.unarchive.replace(
            messageTypeKey: self.messageTypeKey,
            KnockManagementContracts1.V1.MessageTypes.Unarchive.Request.ReplaceQuery(environment: environment)
        )
    }
}
