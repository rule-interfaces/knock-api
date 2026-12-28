public import Knock_Types

extension Knock.Path.V1 {
    public struct Tenants: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var tenants: Knock.Path.V1.Tenants { .init(contract: contract) }
}

extension Knock.Path.V1.Tenants {
    public func list(tenantId: String? = nil, name: String? = nil, after: String? = nil, before: String? = nil, pageSize: Int64? = nil) async throws(Knock.Failure) -> Knock.ListTenantsResponse {
        try await self.contract.v1.tenants.list(KnockContracts.API.V1.Tenants.Request.ListQuery(tenantId: tenantId, name: name, after: after, before: before, pageSize: pageSize))
    }
}
