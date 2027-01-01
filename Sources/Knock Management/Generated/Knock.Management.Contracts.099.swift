public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.MessageType {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let messageTypeKey: String
    }
}

extension Knock.Management.Path.V1.MessageType {
    public var validate: Knock.Management.Path.V1.MessageType.Validate { .init(contract: contract, messageTypeKey: messageTypeKey) }
}

extension Knock.Management.Path.V1.MessageType.Validate {
    public func callAsFunction(
        messageType: Knock.Management.MessageTypeRequest,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Validate.Reply.CallAsFunction {
        try await self.contract.v1.messageTypes.validate(
            messageTypeKey: self.messageTypeKey,
            KnockManagementContracts1.V1.MessageTypes.Validate.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.MessageTypes.Validate.RequestValues.CallAsFunction(messageType: messageType)
        )
    }
}
