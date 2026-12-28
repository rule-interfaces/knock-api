public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Commit {
    public struct Revert: Sendable {
        package let contract: KnockManagementContracts.API
        package let id: String
    }
}

extension Knock.Management.Path.V1.Commit {
    public var revert: Knock.Management.Path.V1.Commit.Revert { .init(contract: contract, id: id) }
}

extension Knock.Management.Path.V1.Commit.Revert {
    public func callAsFunction(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Commits.Revert.Reply.CallAsFunction {
        try await self.contract.v1.commits.revert(id: self.id, KnockManagementContracts1.V1.Commits.Revert.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch))
    }
}
