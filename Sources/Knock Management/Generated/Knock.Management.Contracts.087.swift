public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.Partial {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let partialKey: String
    }
}

extension Knock.Management.Path.V1.Partial {
    public var validate: Knock.Management.Path.V1.Partial.Validate { .init(contract: contract, partialKey: partialKey) }
}

extension Knock.Management.Path.V1.Partial.Validate {
    public func callAsFunction(
        partial: Knock.Management.PartialRequest,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Partials.Validate.Reply.CallAsFunction {
        try await self.contract.v1.partials.validate(
            partialKey: self.partialKey,
            KnockManagementContracts1.V1.Partials.Validate.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Partials.Validate.RequestValues.CallAsFunction(partial: partial)
        )
    }
}
