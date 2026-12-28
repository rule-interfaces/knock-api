public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.WarehouseSync {
    public struct Runs: Sendable {
        package let contract: KnockManagementContracts.API
        package let warehouseSyncKey: String
    }
}

extension Knock.Management.Path.V1.WarehouseSync {
    public var runs: Knock.Management.Path.V1.WarehouseSync.Runs { .init(contract: contract, warehouseSyncKey: warehouseSyncKey) }
}

extension Knock.Management.Path.V1.WarehouseSync.Runs {
    public func list(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Runs.Reply.List {
        try await self.contract.v1.warehouseSyncs.runs.list(warehouseSyncKey: self.warehouseSyncKey, KnockManagementContracts2.V1.WarehouseSyncs.Runs.Request.ListQuery(environment: environment))
    }
}
