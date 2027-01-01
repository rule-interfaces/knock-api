public import Knock_Management_Contracts_1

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
        emailLayout: Knock.Management.EmailLayoutRequest,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.EmailLayouts.Validate.Reply.CallAsFunction {
        try await self.contract.v1.emailLayouts.validate(
            emailLayoutKey: self.emailLayoutKey,
            KnockManagementContracts1.V1.EmailLayouts.Validate.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.EmailLayouts.Validate.RequestValues.CallAsFunction(emailLayout: emailLayout)
        )
    }
}
