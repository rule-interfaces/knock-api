public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1 {
    public struct EmailLayout: Sendable {
        package let contract: KnockManagementContracts.API
        package let emailLayoutKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func emailLayout(_ emailLayoutKey: String) -> Knock.Management.Path.V1.EmailLayout { .init(contract: contract, emailLayoutKey: emailLayoutKey) }
}

extension Knock.Management.Path.V1.EmailLayout {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.EmailLayout {
        try await self.contract.v1.emailLayouts.get(
            emailLayoutKey: self.emailLayoutKey,
            KnockManagementContracts1.V1.EmailLayouts.Request.GetQuery(environment: environment, branch: branch, annotate: annotate, hideUncommittedChanges: hideUncommittedChanges)
        )
    }

    public func upsert(
        emailLayout: Knock.Management.EmailLayoutRequest,
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        force: Bool? = nil,
        commit: Bool? = nil,
        commitMessage: String? = nil,
        allowEmpty: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.EmailLayouts.Reply.Upsert {
        try await self.contract.v1.emailLayouts.upsert(
            emailLayoutKey: self.emailLayoutKey,
            KnockManagementContracts1.V1.EmailLayouts.Request.UpsertQuery(
                environment: environment,
                branch: branch,
                annotate: annotate,
                force: force,
                commit: commit,
                commitMessage: commitMessage,
                allowEmpty: allowEmpty
            ),
            KnockManagementContracts1.V1.EmailLayouts.Request.Upsert(emailLayout: emailLayout)
        )
    }

    public func archive(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.EmailLayouts.Reply.Archive {
        try await self.contract.v1.emailLayouts.archive(emailLayoutKey: self.emailLayoutKey, KnockManagementContracts1.V1.EmailLayouts.Request.ArchiveQuery(environment: environment))
    }
}
