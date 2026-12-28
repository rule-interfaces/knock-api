public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct PreferenceCategory: Sendable {
        package let contract: KnockManagementContracts.API
        package let name: String
    }
}

extension Knock.Management.Path.V1 {
    public func preferenceCategory(_ name: String) -> Knock.Management.Path.V1.PreferenceCategory { .init(contract: contract, name: name) }
}

extension Knock.Management.Path.V1.PreferenceCategory {
    public func upsert() async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.PreferenceCategories.Reply.Upsert {
        try await self.contract.v1.preferenceCategories.upsert(name: self.name)
    }

    public func delete() async throws(Knock.Management.Failure) { try await self.contract.v1.preferenceCategories.delete(name: self.name) }
}
