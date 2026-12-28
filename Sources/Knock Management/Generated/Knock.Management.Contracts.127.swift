import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Branch {
    public struct Rebase: Sendable {
        package let contract: KnockManagementContracts.API
        package let branchSlug: String
    }
}

extension Knock.Management.Path.V1.Branch {
    public var rebase: Knock.Management.Path.V1.Branch.Rebase { .init(contract: contract, branchSlug: branchSlug) }
}

extension Knock.Management.Path.V1.Branch.Rebase {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.Branch {
        try await self.contract.v1.branches.rebase(branchSlug: self.branchSlug, KnockManagementContracts2.V1.Branches.Rebase.RequestValues.CallAsFunctionQuery(environment: environment))
    }
}
