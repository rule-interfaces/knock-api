public import Knock_Types

extension Knock.Path {
    public struct V1: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path {
    public var v1: Knock.Path.V1 { .init(contract: contract) }
}
