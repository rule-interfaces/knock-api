public import Knock_Types

extension Knock.Path.V1.Object.Preference {
    public struct Workflow: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
        package let objectId: String
        package let id: String
        package let key: String
    }
}

extension Knock.Path.V1.Object.Preference {
    public func workflow(_ key: String) -> Knock.Path.V1.Object.Preference.Workflow { .init(contract: contract, collection: collection, objectId: objectId, id: id, key: key) }
}

extension Knock.Path.V1.Object.Preference.Workflow {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update() async throws(Knock.Failure) -> Knock.PreferenceSet {
        try await self.contract.v1.objects.preferences.workflows.update(collection: self.collection, objectId: self.objectId, id: self.id, key: self.key)
    }
}
