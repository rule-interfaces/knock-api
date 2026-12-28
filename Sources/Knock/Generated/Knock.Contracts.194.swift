public import Knock_Types

extension Knock.Path.V1.Collection.Bulk {
    public struct Subscriptions: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
    }
}

extension Knock.Path.V1.Collection.Bulk {
    public var subscriptions: Knock.Path.V1.Collection.Bulk.Subscriptions { .init(contract: contract, collection: collection) }
}
