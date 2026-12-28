import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Sources: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var sources: Knock.Management.Path.V1.Sources { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Sources {
    public func list(
        environment: String? = nil,
        include: [String]? = nil,
        annotate: Bool? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.SourcesResponse {
        try await self.contract.v1.sources.list(
            KnockManagementContracts1.V1.Sources.Request.ListQuery(environment: environment, include: include, annotate: annotate, after: after, before: before, limit: limit)
        )
    }
}
