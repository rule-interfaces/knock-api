public import Knock_Types

extension Knock.Path.V1 {
    public struct Providers: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var providers: Knock.Path.V1.Providers { .init(contract: contract) }
}
