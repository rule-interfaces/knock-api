public import Knock_Types

extension Knock.Path.V1.Messages {
    public struct Batch: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Messages {
    public var batch: Knock.Path.V1.Messages.Batch { .init(contract: contract) }
}
