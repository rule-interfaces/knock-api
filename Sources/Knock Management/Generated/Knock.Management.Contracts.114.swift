public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Translation {
    public struct Discard: Sendable {
        package let contract: KnockManagementContracts.API
        package let localeCode: String
    }
}

extension Knock.Management.Path.V1.Translation {
    public var discard: Knock.Management.Path.V1.Translation.Discard { .init(contract: contract, localeCode: localeCode) }
}

extension Knock.Management.Path.V1.Translation.Discard {
    public func callAsFunction(
        environment: String? = nil,
        branch: String? = nil,
        namespace: String? = nil,
        tenant: String? = nil,
        format: KnockManagementContracts2.V1.Translations.Discard.RequestValues.CallAsFunctionQuery.Format? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Discard.Reply.CallAsFunction {
        try await self.contract.v1.translations.discard(
            localeCode: self.localeCode,
            KnockManagementContracts2.V1.Translations.Discard.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch, namespace: namespace, tenant: tenant, format: format)
        )
    }
}
