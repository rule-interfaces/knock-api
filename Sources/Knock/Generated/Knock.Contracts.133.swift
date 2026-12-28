public import Knock_Types

extension Knock.Path.V1.Tenants.Bulk {
    public struct Set: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Tenants.Bulk {
    public var set: Knock.Path.V1.Tenants.Bulk.Set { .init(contract: contract) }
}

extension Knock.Path.V1.Tenants.Bulk.Set {
    public func callAsFunction(tenants: [Knock.InlineTenantRequest]) async throws(Knock.Failure) -> Knock.BulkOperation {
        try await self.contract.v1.tenants.bulk.set(KnockContracts.API.V1.Tenants.Bulk.Set.RequestValues.CallAsFunction(tenants: tenants))
    }
}
