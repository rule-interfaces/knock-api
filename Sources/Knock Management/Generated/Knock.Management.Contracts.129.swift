public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1.Translation {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let localeCode: String
    }
}

extension Knock.Management.Path.V1.Translation {
    public var validate: Knock.Management.Path.V1.Translation.Validate { .init(contract: contract, localeCode: localeCode) }
}

extension Knock.Management.Path.V1.Translation.Validate {
    public func callAsFunction(
        translation: Knock.Management.TranslationRequest,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Validate.Reply.CallAsFunction {
        try await self.contract.v1.translations.validate(
            localeCode: self.localeCode,
            KnockManagementContracts2.V1.Translations.Validate.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts2.V1.Translations.Validate.RequestValues.CallAsFunction(translation: translation)
        )
    }
}
