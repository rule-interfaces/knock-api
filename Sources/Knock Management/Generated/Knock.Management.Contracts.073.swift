public import Knock_Management_Contracts_1
public import Knock_Management_Types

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
        _ query: KnockManagementContracts1.V1.Partials.Validate.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts1.V1.Partials.Validate.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Partials.Validate.Reply.CallAsFunction {
        try await self.contract.v1.partials.validate(partialKey: self.partialKey, query, request)
    }
}
