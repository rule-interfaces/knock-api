public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.WarehouseSync {
    public struct RetryDelivery: Sendable {
        package let contract: KnockManagementContracts.API
        package let warehouseSyncKey: String
    }
}

extension Knock.Management.Path.V1.WarehouseSync {
    public var retryDelivery: Knock.Management.Path.V1.WarehouseSync.RetryDelivery { .init(contract: contract, warehouseSyncKey: warehouseSyncKey) }
}

extension Knock.Management.Path.V1.WarehouseSync.RetryDelivery {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.Reply.CallAsFunction {
        try await self.contract.v1.warehouseSyncs.retryDelivery(
            warehouseSyncKey: self.warehouseSyncKey,
            KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.RequestValues.CallAsFunctionQuery(environment: environment)
        )
    }
}
