public import Knock_Management_Contracts_1
public import Knock_Management_Types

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
        _ query: KnockManagementContracts1.V1.MessageTypes.Validate.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts1.V1.MessageTypes.Validate.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Validate.Reply.CallAsFunction {
        try await self.contract.v1.messageTypes.validate(messageTypeKey: self.messageTypeKey, query, request)
    }
}
