import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct SourceProviders: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var sourceProviders: Knock.Management.Path.V1.SourceProviders { .init(contract: contract) }
}

extension Knock.Management.Path.V1.SourceProviders {
    public func list() async throws(Knock.Management.Failure) -> Knock.Management.SourceProvidersResponse { try await self.contract.v1.sourceProviders.list() }
}
