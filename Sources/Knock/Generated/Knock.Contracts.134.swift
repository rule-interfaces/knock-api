public import Knock_Types

extension Knock.Path.V1.Tenants.Bulk {
    public struct Delete: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Tenants.Bulk {
    public var delete: Knock.Path.V1.Tenants.Bulk.Delete { .init(contract: contract) }
}

extension Knock.Path.V1.Tenants.Bulk.Delete {
    public func callAsFunction(tenantIds: [String]) async throws(Knock.Failure) -> Knock.BulkOperation {
        try await self.contract.v1.tenants.bulk.delete(KnockContracts.API.V1.Tenants.Bulk.Delete.RequestValues.CallAsFunctionQuery(tenantIds: tenantIds))
    }
}
