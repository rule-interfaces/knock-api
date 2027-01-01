public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct ReusableRequest: Sendable {
        package let contract: KnockManagementContracts.API
        package let reusableRequestKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func reusableRequest(_ reusableRequestKey: String) -> Knock.Management.Path.V1.ReusableRequest { .init(contract: contract, reusableRequestKey: reusableRequestKey) }
}

extension Knock.Management.Path.V1.ReusableRequest {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.ReusableRequest {
        try await self.contract.v1.reusableRequests.get(
            reusableRequestKey: self.reusableRequestKey,
            KnockManagementContracts2.V1.ReusableRequests.Request.GetQuery(environment: environment, branch: branch, annotate: annotate, hideUncommittedChanges: hideUncommittedChanges)
        )
    }

    public func upsert(
        reusableRequest: Knock.Management.ReusableRequestRequest,
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        force: Bool? = nil,
        commit: Bool? = nil,
        commitMessage: String? = nil,
        allowEmpty: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ReusableRequests.Reply.Upsert {
        try await self.contract.v1.reusableRequests.upsert(
            reusableRequestKey: self.reusableRequestKey,
            KnockManagementContracts2.V1.ReusableRequests.Request.UpsertQuery(
                environment: environment,
                branch: branch,
                annotate: annotate,
                force: force,
                commit: commit,
                commitMessage: commitMessage,
                allowEmpty: allowEmpty
            ),
            KnockManagementContracts2.V1.ReusableRequests.Request.Upsert(reusableRequest: reusableRequest)
        )
    }

    public func archive(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ReusableRequests.Reply.Archive {
        try await self.contract.v1.reusableRequests.archive(reusableRequestKey: self.reusableRequestKey, KnockManagementContracts2.V1.ReusableRequests.Request.ArchiveQuery(environment: environment))
    }
}
