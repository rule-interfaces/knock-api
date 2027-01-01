import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Environment: Sendable {
        package let contract: KnockManagementContracts.API
        package let environmentSlug: String
    }
}

extension Knock.Management.Path.V1 {
    public func environment(_ environmentSlug: String) -> Knock.Management.Path.V1.Environment { .init(contract: contract, environmentSlug: environmentSlug) }
}

extension Knock.Management.Path.V1.Environment {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.Environment { try await self.contract.v1.environments.get(environmentSlug: self.environmentSlug) }

    public func update(hidePiiData: Bool? = nil, labelColor: String? = nil, name: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.Environment {
        try await self.contract.v1.environments.update(
            environmentSlug: self.environmentSlug,
            KnockManagementContracts1.V1.Environments.Request.Update(hidePiiData: hidePiiData, labelColor: labelColor, name: name)
        )
    }

    public func delete() async throws(Knock.Management.Failure) { try await self.contract.v1.environments.delete(environmentSlug: self.environmentSlug) }
}
