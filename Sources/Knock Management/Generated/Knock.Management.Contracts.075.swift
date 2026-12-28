public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Partial {
    public struct Unarchive: Sendable {
        package let contract: KnockManagementContracts.API
        package let partialKey: String
    }
}

extension Knock.Management.Path.V1.Partial {
    public var unarchive: Knock.Management.Path.V1.Partial.Unarchive { .init(contract: contract, partialKey: partialKey) }
}

extension Knock.Management.Path.V1.Partial.Unarchive {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Partials.Unarchive.Reply.CallAsFunction {
        try await self.contract.v1.partials.unarchive(partialKey: self.partialKey, KnockManagementContracts1.V1.Partials.Unarchive.RequestValues.CallAsFunctionQuery(environment: environment))
    }
}
