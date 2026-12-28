public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.EmailLayout {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let emailLayoutKey: String
    }
}

extension Knock.Management.Path.V1.EmailLayout {
    public var validate: Knock.Management.Path.V1.EmailLayout.Validate { .init(contract: contract, emailLayoutKey: emailLayoutKey) }
}

extension Knock.Management.Path.V1.EmailLayout.Validate {
    public func callAsFunction(
        _ query: KnockManagementContracts1.V1.EmailLayouts.Validate.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts1.V1.EmailLayouts.Validate.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.EmailLayouts.Validate.Reply.CallAsFunction {
        try await self.contract.v1.emailLayouts.validate(emailLayoutKey: self.emailLayoutKey, query, request)
    }
}
