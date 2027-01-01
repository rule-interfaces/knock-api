public import JSON
public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1 {
    public struct Source: Sendable {
        package let contract: KnockManagementContracts.API
        package let key: String
    }
}

extension Knock.Management.Path.V1 {
    public func source(_ key: String) -> Knock.Management.Path.V1.Source { .init(contract: contract, key: key) }
}

extension Knock.Management.Path.V1.Source {
    public func rehearse(payload: JSON, environment: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.SourceRehearseResponse {
        try await self.contract.v1.sources.rehearse(
            key: self.key,
            KnockManagementContracts1.V1.Sources.Request.RehearseQuery(environment: environment),
            KnockManagementContracts1.V1.Sources.Request.Rehearse(payload: payload)
        )
    }

    public func get(environment: String? = nil, annotate: Bool? = nil) async throws(Knock.Management.Failure) -> Knock.Management.Source {
        try await self.contract.v1.sources.get(key: self.key, KnockManagementContracts1.V1.Sources.Request.GetQuery(environment: environment, annotate: annotate))
    }

    public func upsert(
        source: Knock.Management.SourceRequest,
        environment: String? = nil,
        annotate: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Sources.Reply.Upsert {
        try await self.contract.v1.sources.upsert(
            key: self.key,
            KnockManagementContracts1.V1.Sources.Request.UpsertQuery(environment: environment, annotate: annotate),
            KnockManagementContracts1.V1.Sources.Request.Upsert(source: source)
        )
    }

    public func delete(environment: String? = nil) async throws(Knock.Management.Failure) {
        try await self.contract.v1.sources.delete(key: self.key, KnockManagementContracts1.V1.Sources.Request.DeleteQuery(environment: environment))
    }
}
