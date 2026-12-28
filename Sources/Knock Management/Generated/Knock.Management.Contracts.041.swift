public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Warehouses: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var warehouses: Knock.Management.Path.V1.Warehouses { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Warehouses {
    public func list(
        environment: String? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Warehouses.Reply.List {
        try await self.contract.v1.warehouses.list(KnockManagementContracts2.V1.Warehouses.Request.ListQuery(environment: environment, after: after, before: before, limit: limit))
    }
}
