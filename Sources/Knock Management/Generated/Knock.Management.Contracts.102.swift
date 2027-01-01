import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Environment {
    public struct Defaults: Sendable {
        package let contract: KnockManagementContracts.API
        package let environmentSlug: String
    }
}

extension Knock.Management.Path.V1.Environment {
    public var defaults: Knock.Management.Path.V1.Environment.Defaults { .init(contract: contract, environmentSlug: environmentSlug) }
}

extension Knock.Management.Path.V1.Environment.Defaults {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.EnvironmentDefaults { try await self.contract.v1.environments.defaults.get(environmentSlug: self.environmentSlug) }

    public func upsert(preferenceSet: Knock.Management.EnvironmentDefaultsPreferenceSet? = nil) async throws(Knock.Management.Failure) -> Knock.Management.EnvironmentDefaults {
        try await self.contract.v1.environments.defaults.upsert(environmentSlug: self.environmentSlug, KnockManagementContracts1.V1.Environments.Defaults.Request.Upsert(preferenceSet: preferenceSet))
    }
}
