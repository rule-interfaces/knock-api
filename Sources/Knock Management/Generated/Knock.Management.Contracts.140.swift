public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct Warehouse: Sendable {
        package let contract: KnockManagementContracts.API
        package let warehouseKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func warehouse(_ warehouseKey: String) -> Knock.Management.Path.V1.Warehouse { .init(contract: contract, warehouseKey: warehouseKey) }
}

extension Knock.Management.Path.V1.Warehouse {
    public func get(environment: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.Warehouse {
        try await self.contract.v1.warehouses.get(warehouseKey: self.warehouseKey, KnockManagementContracts2.V1.Warehouses.Request.GetQuery(environment: environment))
    }

    public func upsert(warehouse: Knock.Management.WarehouseRequest, environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Warehouses.Reply.Upsert {
        try await self.contract.v1.warehouses.upsert(
            warehouseKey: self.warehouseKey,
            KnockManagementContracts2.V1.Warehouses.Request.UpsertQuery(environment: environment),
            KnockManagementContracts2.V1.Warehouses.Request.Upsert(warehouse: warehouse)
        )
    }

    public func archive(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Warehouses.Reply.Archive {
        try await self.contract.v1.warehouses.archive(warehouseKey: self.warehouseKey, KnockManagementContracts2.V1.Warehouses.Request.ArchiveQuery(environment: environment))
    }
}
