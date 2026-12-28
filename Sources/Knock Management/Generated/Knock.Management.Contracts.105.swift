public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.WarehouseSync {
    public struct Settings: Sendable {
        package let contract: KnockManagementContracts.API
        package let warehouseSyncKey: String
    }
}

extension Knock.Management.Path.V1.WarehouseSync {
    public var settings: Knock.Management.Path.V1.WarehouseSync.Settings { .init(contract: contract, warehouseSyncKey: warehouseSyncKey) }
}

extension Knock.Management.Path.V1.WarehouseSync.Settings {
    public func update(
        _ query: KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request.UpdateQuery,
        _ request: KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request.Update
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Settings.Reply.Update {
        try await self.contract.v1.warehouseSyncs.settings.update(warehouseSyncKey: self.warehouseSyncKey, query, request)
    }
}
