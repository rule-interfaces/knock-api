public import Knock_Types

extension Knock.Path.V1 {
    public struct Tenant: Sendable {
        package let contract: KnockContracts.API
        package let id: String
    }
}

extension Knock.Path.V1 {
    public func tenant(_ id: String) -> Knock.Path.V1.Tenant { .init(contract: contract, id: id) }
}

extension Knock.Path.V1.Tenant {
    public func get(resolveFullPreferenceSettings: Bool? = nil) async throws(Knock.Failure) -> Knock.Tenant {
        try await self.contract.v1.tenants.get(id: self.id, KnockContracts.API.V1.Tenants.Request.GetQuery(resolveFullPreferenceSettings: resolveFullPreferenceSettings))
    }

    public func set(_ query: KnockContracts.API.V1.Tenants.Request.SetQuery, _ request: KnockContracts.API.V1.Tenants.Request.Set) async throws(Knock.Failure) -> Knock.Tenant {
        try await self.contract.v1.tenants.set(id: self.id, query, request)
    }

    public func delete() async throws(Knock.Failure) { try await self.contract.v1.tenants.delete(id: self.id) }
}
