public import Knock_Types

extension Knock.Path.V1 {
    public struct Integrations: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var integrations: Knock.Path.V1.Integrations { .init(contract: contract) }
}
