public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct WarehouseSyncs: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var warehouseSyncs: Knock.Management.Path.V1.WarehouseSyncs { .init(contract: contract) }
}

extension Knock.Management.Path.V1.WarehouseSyncs {
    public func list(
        environment: String? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil,
        hideUncommittedChanges: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Reply.List {
        try await self.contract.v1.warehouseSyncs.list(
            KnockManagementContracts2.V1.WarehouseSyncs.Request.ListQuery(environment: environment, after: after, before: before, limit: limit, hideUncommittedChanges: hideUncommittedChanges)
        )
    }
}
