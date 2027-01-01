public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct Guide: Sendable {
        package let contract: KnockManagementContracts.API
        package let guideKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func guide(_ guideKey: String) -> Knock.Management.Path.V1.Guide { .init(contract: contract, guideKey: guideKey) }
}

extension Knock.Management.Path.V1.Guide {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil,
        includeJsonSchema: Bool? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.Guide {
        try await self.contract.v1.guides.get(
            guideKey: self.guideKey,
            KnockManagementContracts2.V1.Guides.Request.GetQuery(
                environment: environment,
                branch: branch,
                annotate: annotate,
                hideUncommittedChanges: hideUncommittedChanges,
                includeJsonSchema: includeJsonSchema
            )
        )
    }

    public func upsert(
        guide: Knock.Management.GuideRequest,
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        force: Bool? = nil,
        commit: Bool? = nil,
        commitMessage: String? = nil,
        allowEmpty: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Guides.Reply.Upsert {
        try await self.contract.v1.guides.upsert(
            guideKey: self.guideKey,
            KnockManagementContracts2.V1.Guides.Request.UpsertQuery(
                environment: environment,
                branch: branch,
                annotate: annotate,
                force: force,
                commit: commit,
                commitMessage: commitMessage,
                allowEmpty: allowEmpty
            ),
            KnockManagementContracts2.V1.Guides.Request.Upsert(guide: guide)
        )
    }

    public func archive(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Guides.Reply.Archive {
        try await self.contract.v1.guides.archive(guideKey: self.guideKey, KnockManagementContracts2.V1.Guides.Request.ArchiveQuery(environment: environment))
    }
}
