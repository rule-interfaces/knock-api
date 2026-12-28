public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Translations: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var translations: Knock.Management.Path.V1.Translations { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Translations {
    public func list(
        localeCode: String? = nil,
        namespace: String? = nil,
        tenant: String? = nil,
        format: KnockManagementContracts2.V1.Translations.Request.ListQuery.Format? = nil,
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Reply.List {
        try await self.contract.v1.translations.list(
            KnockManagementContracts2.V1.Translations.Request.ListQuery(
                localeCode: localeCode,
                namespace: namespace,
                tenant: tenant,
                format: format,
                environment: environment,
                branch: branch,
                annotate: annotate,
                hideUncommittedChanges: hideUncommittedChanges,
                after: after,
                before: before,
                limit: limit
            )
        )
    }
}
