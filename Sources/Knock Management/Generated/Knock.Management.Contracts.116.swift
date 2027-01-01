public import Knock_Management_Contracts_2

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
        environment: String? = nil,
        enabled: Bool? = nil,
        frequencyMinutes: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Settings.Reply.Update {
        try await self.contract.v1.warehouseSyncs.settings.update(
            warehouseSyncKey: self.warehouseSyncKey,
            KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request.UpdateQuery(environment: environment),
            KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request.Update(enabled: enabled, frequencyMinutes: frequencyMinutes)
        )
    }
}
