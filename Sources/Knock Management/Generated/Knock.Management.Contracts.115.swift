public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Translation {
    public struct Unarchive: Sendable {
        package let contract: KnockManagementContracts.API
        package let localeCode: String
    }
}

extension Knock.Management.Path.V1.Translation {
    public var unarchive: Knock.Management.Path.V1.Translation.Unarchive { .init(contract: contract, localeCode: localeCode) }
}

extension Knock.Management.Path.V1.Translation.Unarchive {
    public func callAsFunction(
        environment: String? = nil,
        namespace: String? = nil,
        tenant: String? = nil,
        format: KnockManagementContracts2.V1.Translations.Unarchive.RequestValues.CallAsFunctionQuery.Format? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Unarchive.Reply.CallAsFunction {
        try await self.contract.v1.translations.unarchive(
            localeCode: self.localeCode,
            KnockManagementContracts2.V1.Translations.Unarchive.RequestValues.CallAsFunctionQuery(environment: environment, namespace: namespace, tenant: tenant, format: format)
        )
    }
}
