public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Feedback: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var feedback: Knock.Management.Path.V1.Feedback { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Feedback {
    public func create(
        message: String,
        context: KnockManagementContracts1.V1.Feedback.Request.Create.Context? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Feedback.Reply.Create {
        try await self.contract.v1.feedback.create(KnockManagementContracts1.V1.Feedback.Request.Create(message: message, context: context))
    }
}
