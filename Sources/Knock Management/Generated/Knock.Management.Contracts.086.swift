public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1 {
    public struct Partial: Sendable {
        package let contract: KnockManagementContracts.API
        package let partialKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func partial(_ partialKey: String) -> Knock.Management.Path.V1.Partial { .init(contract: contract, partialKey: partialKey) }
}

extension Knock.Management.Path.V1.Partial {
    public func get(environment: String? = nil, branch: String? = nil, annotate: Bool? = nil, hideUncommittedChanges: Bool? = nil) async throws(Knock.Management.Failure) -> Knock.Management.Partial {
        try await self.contract.v1.partials.get(
            partialKey: self.partialKey,
            KnockManagementContracts1.V1.Partials.Request.GetQuery(environment: environment, branch: branch, annotate: annotate, hideUncommittedChanges: hideUncommittedChanges)
        )
    }

    public func upsert(
        partial: Knock.Management.PartialRequest,
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        force: Bool? = nil,
        commit: Bool? = nil,
        commitMessage: String? = nil,
        allowEmpty: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Partials.Reply.Upsert {
        try await self.contract.v1.partials.upsert(
            partialKey: self.partialKey,
            KnockManagementContracts1.V1.Partials.Request.UpsertQuery(
                environment: environment,
                branch: branch,
                annotate: annotate,
                force: force,
                commit: commit,
                commitMessage: commitMessage,
                allowEmpty: allowEmpty
            ),
            KnockManagementContracts1.V1.Partials.Request.Upsert(partial: partial)
        )
    }

    public func archive(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Partials.Reply.Archive {
        try await self.contract.v1.partials.archive(partialKey: self.partialKey, KnockManagementContracts1.V1.Partials.Request.ArchiveQuery(environment: environment))
    }
}
