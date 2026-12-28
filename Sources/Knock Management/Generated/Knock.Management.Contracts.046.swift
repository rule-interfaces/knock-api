public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Branches: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var branches: Knock.Management.Path.V1.Branches { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Branches {
    public func list(
        environment: String? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Branches.Reply.List {
        try await self.contract.v1.branches.list(KnockManagementContracts2.V1.Branches.Request.ListQuery(environment: environment, after: after, before: before, limit: limit))
    }
}
