public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Warehouse {
    public struct Test: Sendable {
        package let contract: KnockManagementContracts.API
        package let warehouseKey: String
    }
}

extension Knock.Management.Path.V1.Warehouse {
    public var test: Knock.Management.Path.V1.Warehouse.Test { .init(contract: contract, warehouseKey: warehouseKey) }
}

extension Knock.Management.Path.V1.Warehouse.Test {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Warehouses.Test.Reply.CallAsFunction {
        try await self.contract.v1.warehouses.test(warehouseKey: self.warehouseKey, KnockManagementContracts2.V1.Warehouses.Test.RequestValues.CallAsFunctionQuery(environment: environment))
    }
}
