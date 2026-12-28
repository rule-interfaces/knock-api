public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Commit {
    public struct Promote: Sendable {
        package let contract: KnockManagementContracts.API
        package let id: String
    }
}

extension Knock.Management.Path.V1.Commit {
    public var promote: Knock.Management.Path.V1.Commit.Promote { .init(contract: contract, id: id) }
}

extension Knock.Management.Path.V1.Commit.Promote {
    public func callAsFunction() async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionId {
        try await self.contract.v1.commits.promote(id: self.id)
    }
}
