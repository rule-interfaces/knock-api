public import Knock_Types

extension Knock.Path.V1.User.Preference {
    public struct Workflow: Sendable {
        package let contract: KnockContracts.API
        package let userId: String
        package let id: String
        package let key: String
    }
}

extension Knock.Path.V1.User.Preference {
    public func workflow(_ key: String) -> Knock.Path.V1.User.Preference.Workflow { .init(contract: contract, userId: userId, id: id, key: key) }
}

extension Knock.Path.V1.User.Preference.Workflow {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update() async throws(Knock.Failure) -> Knock.PreferenceSet { try await self.contract.v1.users.preferences.workflows.update(userId: self.userId, id: self.id, key: self.key) }
}
