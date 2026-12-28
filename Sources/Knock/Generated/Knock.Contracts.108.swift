public import Knock_Types

extension Knock.Path.V1 {
    public struct Objects: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var objects: Knock.Path.V1.Objects { .init(contract: contract) }
}
