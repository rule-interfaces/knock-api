public import JSON
public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct PreferenceCenter: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var preferenceCenter: Knock.Management.Path.V1.PreferenceCenter { .init(contract: contract) }
}

extension Knock.Management.Path.V1.PreferenceCenter {
    public func get(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.PreferenceCenter.Reply.Get {
        try await self.contract.v1.preferenceCenter.get(KnockManagementContracts2.V1.PreferenceCenter.Request.GetQuery(environment: environment))
    }

    public func upsert(config: JSON, environment: String? = nil, enabled: Bool? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.PreferenceCenter.Reply.Upsert {
        try await self.contract.v1.preferenceCenter.upsert(
            KnockManagementContracts2.V1.PreferenceCenter.Request.UpsertQuery(environment: environment),
            KnockManagementContracts2.V1.PreferenceCenter.Request.Upsert(config: config, enabled: enabled)
        )
    }
}
