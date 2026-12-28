public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct WarehouseSync: Sendable {
        package let contract: KnockManagementContracts.API
        package let warehouseSyncKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func warehouseSync(_ warehouseSyncKey: String) -> Knock.Management.Path.V1.WarehouseSync { .init(contract: contract, warehouseSyncKey: warehouseSyncKey) }
}

extension Knock.Management.Path.V1.WarehouseSync {
    public func get(environment: String? = nil, hideUncommittedChanges: Bool? = nil) async throws(Knock.Management.Failure) -> Knock.Management.WarehouseSync {
        try await self.contract.v1.warehouseSyncs.get(
            warehouseSyncKey: self.warehouseSyncKey,
            KnockManagementContracts2.V1.WarehouseSyncs.Request.GetQuery(environment: environment, hideUncommittedChanges: hideUncommittedChanges)
        )
    }

    public func upsert(
        _ query: KnockManagementContracts2.V1.WarehouseSyncs.Request.UpsertQuery,
        _ request: KnockManagementContracts2.V1.WarehouseSyncs.Request.Upsert
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Reply.Upsert {
        try await self.contract.v1.warehouseSyncs.upsert(warehouseSyncKey: self.warehouseSyncKey, query, request)
    }

    public func archive(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Reply.Archive {
        try await self.contract.v1.warehouseSyncs.archive(warehouseSyncKey: self.warehouseSyncKey, KnockManagementContracts2.V1.WarehouseSyncs.Request.ArchiveQuery(environment: environment))
    }
}
