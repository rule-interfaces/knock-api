import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Source {
    public struct Status: Sendable {
        package let contract: KnockManagementContracts.API
        package let key: String
    }
}

extension Knock.Management.Path.V1.Source {
    public var status: Knock.Management.Path.V1.Source.Status { .init(contract: contract, key: key) }
}

extension Knock.Management.Path.V1.Source.Status {
    public func get(environment: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.SourceStatusResponse {
        try await self.contract.v1.sources.status.get(key: self.key, KnockManagementContracts1.V1.Sources.Status.Request.GetQuery(environment: environment))
    }
}
