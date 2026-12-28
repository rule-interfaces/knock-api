public import Knock_Types

extension Knock.Path.V1.Collection.Bulk {
    public struct Set: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
    }
}

extension Knock.Path.V1.Collection.Bulk {
    public var set: Knock.Path.V1.Collection.Bulk.Set { .init(contract: contract, collection: collection) }
}

extension Knock.Path.V1.Collection.Bulk.Set {
    public func callAsFunction(objects: [Knock.BulkSetObjectRequest]) async throws(Knock.Failure) -> Knock.BulkOperation {
        try await self.contract.v1.objects.bulk.set(collection: self.collection, KnockContracts.API.V1.Objects.Bulk.Set.RequestValues.CallAsFunction(objects: objects))
    }
}
