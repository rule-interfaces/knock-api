import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Branch: Sendable {
        package let contract: KnockManagementContracts.API
        package let branchSlug: String
    }
}

extension Knock.Management.Path.V1 {
    public func branch(_ branchSlug: String) -> Knock.Management.Path.V1.Branch { .init(contract: contract, branchSlug: branchSlug) }
}

extension Knock.Management.Path.V1.Branch {
    public func get(environment: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.Branch {
        try await self.contract.v1.branches.get(branchSlug: self.branchSlug, KnockManagementContracts2.V1.Branches.Request.GetQuery(environment: environment))
    }

    public func update(environment: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.Branch {
        try await self.contract.v1.branches.update(branchSlug: self.branchSlug, KnockManagementContracts2.V1.Branches.Request.UpdateQuery(environment: environment))
    }

    public func delete(environment: String? = nil) async throws(Knock.Management.Failure) {
        try await self.contract.v1.branches.delete(branchSlug: self.branchSlug, KnockManagementContracts2.V1.Branches.Request.DeleteQuery(environment: environment))
    }
}
