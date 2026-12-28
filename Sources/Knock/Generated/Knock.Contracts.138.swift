public import Knock_Types

extension Knock.Path.V1 {
    public struct Audiences: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var audiences: Knock.Path.V1.Audiences { .init(contract: contract) }
}
