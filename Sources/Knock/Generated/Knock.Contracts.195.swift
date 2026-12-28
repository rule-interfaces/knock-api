public import Knock_Types

extension Knock.Path.V1.Collection.Bulk.Subscriptions {
    public struct Delete: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
    }
}

extension Knock.Path.V1.Collection.Bulk.Subscriptions {
    public var delete: Knock.Path.V1.Collection.Bulk.Subscriptions.Delete { .init(contract: contract, collection: collection) }
}

extension Knock.Path.V1.Collection.Bulk.Subscriptions.Delete {
    public func callAsFunction(subscriptions: [KnockContracts.API.V1.Objects.Bulk.Subscriptions.Delete.RequestValues.CallAsFunction.Subscriptions]) async throws(Knock.Failure) -> Knock.BulkOperation {
        try await self.contract.v1.objects.bulk.subscriptions.delete(
            collection: self.collection,
            KnockContracts.API.V1.Objects.Bulk.Subscriptions.Delete.RequestValues.CallAsFunction(subscriptions: subscriptions)
        )
    }
}
