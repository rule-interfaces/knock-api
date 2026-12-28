public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Audience: Sendable {
        package let contract: KnockManagementContracts.API
        package let audienceKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func audience(_ audienceKey: String) -> Knock.Management.Path.V1.Audience { .init(contract: contract, audienceKey: audienceKey) }
}

extension Knock.Management.Path.V1.Audience {
    public func get(environment: String? = nil, branch: String? = nil, annotate: Bool? = nil, hideUncommittedChanges: Bool? = nil) async throws(Knock.Management.Failure) -> Knock.Management.Audience {
        try await self.contract.v1.audiences.get(
            audienceKey: self.audienceKey,
            KnockManagementContracts2.V1.Audiences.Request.GetQuery(environment: environment, branch: branch, annotate: annotate, hideUncommittedChanges: hideUncommittedChanges)
        )
    }

    public func upsert(
        _ query: KnockManagementContracts2.V1.Audiences.Request.UpsertQuery,
        _ request: KnockManagementContracts2.V1.Audiences.Request.Upsert
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Audiences.Reply.Upsert {
        try await self.contract.v1.audiences.upsert(audienceKey: self.audienceKey, query, request)
    }

    public func archive(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Audiences.Reply.Archive {
        try await self.contract.v1.audiences.archive(audienceKey: self.audienceKey, KnockManagementContracts2.V1.Audiences.Request.ArchiveQuery(environment: environment))
    }
}
