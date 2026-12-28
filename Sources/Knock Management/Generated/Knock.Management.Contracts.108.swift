public import Knock_Management_Contracts_2
public import Knock_Management_Types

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
        _ query: KnockManagementContracts2.V1.WarehouseSyncs.Validate.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts2.V1.WarehouseSyncs.Validate.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.WarehouseSyncs.Validate.Reply.CallAsFunction {
        try await self.contract.v1.warehouseSyncs.validate(warehouseSyncKey: self.warehouseSyncKey, query, request)
    }
}
