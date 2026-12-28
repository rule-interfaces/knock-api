public import Knock_Types

extension Knock.Path.V1.Collection.Bulk {
    public struct Delete: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
    }
}

extension Knock.Path.V1.Collection.Bulk {
    public var delete: Knock.Path.V1.Collection.Bulk.Delete { .init(contract: contract, collection: collection) }
}

extension Knock.Path.V1.Collection.Bulk.Delete {
    public func callAsFunction(objectIds: [String]) async throws(Knock.Failure) -> Knock.BulkOperation {
        try await self.contract.v1.objects.bulk.delete(collection: self.collection, KnockContracts.API.V1.Objects.Bulk.Delete.RequestValues.CallAsFunction(objectIds: objectIds))
    }
}
