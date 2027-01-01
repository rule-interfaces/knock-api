public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1.WarehouseSync {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let warehouseSyncKey: String
    }
}

extension Knock.Management.Path.V1.WarehouseSync {
    public var validate: Knock.Management.Path.V1.WarehouseSync.Validate { .init(contract: contract, warehouseSyncKey: warehouseSyncKey) }
}

extension Knock.Management.Path.V1.WarehouseSync.Validate {
    public func callAsFunction(
        warehouseSync: Knock.Management.WarehouseSyncRequest,
        environment: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Validate.Reply.CallAsFunction {
        try await self.contract.v1.warehouseSyncs.validate(
            warehouseSyncKey: self.warehouseSyncKey,
            KnockManagementContracts2.V1.WarehouseSyncs.Validate.RequestValues.CallAsFunctionQuery(environment: environment),
            KnockManagementContracts2.V1.WarehouseSyncs.Validate.RequestValues.CallAsFunction(warehouseSync: warehouseSync)
        )
    }
}
