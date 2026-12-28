public import Knock_Types

extension Knock.Path.V1.Collection {
    public struct Bulk: Sendable {
        package let contract: KnockContracts.API
        package let collection: String
    }
}

extension Knock.Path.V1.Collection {
    public var bulk: Knock.Path.V1.Collection.Bulk { .init(contract: contract, collection: collection) }
}
