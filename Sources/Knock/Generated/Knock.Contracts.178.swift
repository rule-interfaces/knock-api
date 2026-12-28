public import Knock_Types

extension Knock.Path.V1.Object {
    public struct Preferences: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
        package let objectId: String
    }
}

extension Knock.Path.V1.Object {
    public var preferences: Knock.Path.V1.Object.Preferences { .init(contract: contract, collection: collection, objectId: objectId) }
}

extension Knock.Path.V1.Object.Preferences {
    public func list() async throws(Knock.Failure) -> [Knock.PreferenceSet] { try await self.contract.v1.objects.preferences.list(collection: self.collection, objectId: self.objectId) }
}
