public import Knock_Management_Contracts_2
public import Knock_Management_Types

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

    public func upsert(
        _ query: KnockManagementContracts2.V1.PreferenceCenter.Request.UpsertQuery,
        _ request: KnockManagementContracts2.V1.PreferenceCenter.Request.Upsert
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.PreferenceCenter.Reply.Upsert {
        try await self.contract.v1.preferenceCenter.upsert(query, request)
    }
}
