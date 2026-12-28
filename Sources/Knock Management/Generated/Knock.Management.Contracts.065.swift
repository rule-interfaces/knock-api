import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Commit: Sendable {
        package let contract: KnockManagementContracts.API
        package let id: String
    }
}

extension Knock.Management.Path.V1 {
    public func commit(_ id: String) -> Knock.Management.Path.V1.Commit { .init(contract: contract, id: id) }
}

extension Knock.Management.Path.V1.Commit {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.Commit { try await self.contract.v1.commits.get(id: self.id) }
}
