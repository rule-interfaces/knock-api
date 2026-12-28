public import Knock_Types

extension Knock.Path.V1.Collection.Bulk.Subscriptions {
    public struct Add: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
    }
}

extension Knock.Path.V1.Collection.Bulk.Subscriptions {
    public var add: Knock.Path.V1.Collection.Bulk.Subscriptions.Add { .init(contract: contract, collection: collection) }
}

extension Knock.Path.V1.Collection.Bulk.Subscriptions.Add {
    public func callAsFunction(subscriptions: [KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.RequestValues.CallAsFunction.Subscriptions]) async throws(Knock.Failure) -> Knock.BulkOperation {
        try await self.contract.v1.objects.bulk.subscriptions.add(
            collection: self.collection,
            KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.RequestValues.CallAsFunction(subscriptions: subscriptions)
        )
    }
}
