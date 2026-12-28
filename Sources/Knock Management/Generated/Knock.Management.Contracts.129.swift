public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct SourceProvider: Sendable {
        package let contract: KnockManagementContracts.API
        package let key: String
    }
}

extension Knock.Management.Path.V1 {
    public func sourceProvider(_ key: String) -> Knock.Management.Path.V1.SourceProvider { .init(contract: contract, key: key) }
}

extension Knock.Management.Path.V1.SourceProvider {
    public func get(include: [KnockManagementContracts2.V1.SourceProviders.Request.GetQuery.Include]? = nil) async throws(Knock.Management.Failure) -> Knock.Management.SourceProviderResponse {
        try await self.contract.v1.sourceProviders.get(key: self.key, KnockManagementContracts2.V1.SourceProviders.Request.GetQuery(include: include))
    }
}
