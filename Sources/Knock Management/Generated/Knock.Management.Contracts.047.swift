import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct PreferenceCategories: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var preferenceCategories: Knock.Management.Path.V1.PreferenceCategories { .init(contract: contract) }
}

extension Knock.Management.Path.V1.PreferenceCategories {
    public func list() async throws(Knock.Management.Failure) -> Knock.Management.PreferenceCategoriesResponse { try await self.contract.v1.preferenceCategories.list() }
}
