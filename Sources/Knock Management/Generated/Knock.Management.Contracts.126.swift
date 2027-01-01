public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct Translation: Sendable {
        package let contract: KnockManagementContracts.API
        package let localeCode: String
    }
}

extension Knock.Management.Path.V1 {
    public func translation(_ localeCode: String) -> Knock.Management.Path.V1.Translation { .init(contract: contract, localeCode: localeCode) }
}

extension Knock.Management.Path.V1.Translation {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        format: KnockManagementContracts2.V1.Translations.Request.GetQuery.Format? = nil,
        namespace: String? = nil,
        tenant: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Reply.Get {
        try await self.contract.v1.translations.get(
            localeCode: self.localeCode,
            KnockManagementContracts2.V1.Translations.Request.GetQuery(
                environment: environment,
                branch: branch,
                format: format,
                namespace: namespace,
                tenant: tenant,
                annotate: annotate,
                hideUncommittedChanges: hideUncommittedChanges
            )
        )
    }

    public func upsert(
        namespace: String,
        translation: Knock.Management.TranslationRequest,
        environment: String? = nil,
        branch: String? = nil,
        tenant: String? = nil,
        format: KnockManagementContracts2.V1.Translations.Request.UpsertQuery.Format? = nil,
        annotate: Bool? = nil,
        force: Bool? = nil,
        commit: Bool? = nil,
        commitMessage: String? = nil,
        allowEmpty: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Reply.Upsert {
        try await self.contract.v1.translations.upsert(
            localeCode: self.localeCode,
            KnockManagementContracts2.V1.Translations.Request.UpsertQuery(
                namespace: namespace,
                environment: environment,
                branch: branch,
                tenant: tenant,
                format: format,
                annotate: annotate,
                force: force,
                commit: commit,
                commitMessage: commitMessage,
                allowEmpty: allowEmpty
            ),
            KnockManagementContracts2.V1.Translations.Request.Upsert(translation: translation)
        )
    }

    public func archive(environment: String? = nil, namespace: String? = nil, tenant: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Reply.Archive {
        try await self.contract.v1.translations.archive(
            localeCode: self.localeCode,
            KnockManagementContracts2.V1.Translations.Request.ArchiveQuery(environment: environment, namespace: namespace, tenant: tenant)
        )
    }
}
