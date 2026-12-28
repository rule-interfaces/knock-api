public import Knock_Types

extension Knock.Path.V1 {
    public struct BulkOperations: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var bulkOperations: Knock.Path.V1.BulkOperations { .init(contract: contract) }
}
