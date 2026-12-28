public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Partial {
    public struct Discard: Sendable {
        package let contract: KnockManagementContracts.API
        package let partialKey: String
    }
}

extension Knock.Management.Path.V1.Partial {
    public var discard: Knock.Management.Path.V1.Partial.Discard { .init(contract: contract, partialKey: partialKey) }
}

extension Knock.Management.Path.V1.Partial.Discard {
    public func callAsFunction(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Partials.Discard.Reply.CallAsFunction {
        try await self.contract.v1.partials.discard(
            partialKey: self.partialKey,
            KnockManagementContracts1.V1.Partials.Discard.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch)
        )
    }
}
