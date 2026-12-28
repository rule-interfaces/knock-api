public import Knock_Types

extension Knock.Path.V1 {
    public struct Workflows: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var workflows: Knock.Path.V1.Workflows { .init(contract: contract) }
}
