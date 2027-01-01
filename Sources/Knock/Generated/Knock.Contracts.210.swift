public import JSON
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

    public func set(
        resolveFullPreferenceSettings: Bool? = nil,
        channelData: KnockContracts.API.V1.Tenants.Request.Set.ChannelData? = nil,
        name: String? = nil,
        settings: KnockContracts.API.V1.Tenants.Request.Set.Settings? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Knock.Failure) -> Knock.Tenant {
        try await self.contract.v1.tenants.set(
            id: self.id,
            KnockContracts.API.V1.Tenants.Request.SetQuery(resolveFullPreferenceSettings: resolveFullPreferenceSettings),
            KnockContracts.API.V1.Tenants.Request.Set(channelData: channelData, name: name, settings: settings, additional: additional)
        )
    }

    public func delete() async throws(Knock.Failure) { try await self.contract.v1.tenants.delete(id: self.id) }
}
