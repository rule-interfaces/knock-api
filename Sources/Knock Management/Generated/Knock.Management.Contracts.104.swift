public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.WarehouseSync {
    public struct Run: Sendable {
        package let contract: KnockManagementContracts.API
        package let warehouseSyncKey: String
    }
}

extension Knock.Management.Path.V1.WarehouseSync {
    public var run: Knock.Management.Path.V1.WarehouseSync.Run { .init(contract: contract, warehouseSyncKey: warehouseSyncKey) }
}

extension Knock.Management.Path.V1.WarehouseSync.Run {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Run.Reply.CallAsFunction {
        try await self.contract.v1.warehouseSyncs.run(
            warehouseSyncKey: self.warehouseSyncKey,
            KnockManagementContracts2.V1.WarehouseSyncs.Run.RequestValues.CallAsFunctionQuery(environment: environment)
        )
    }
}
