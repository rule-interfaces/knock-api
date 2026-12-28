public import Knock_Types

extension Knock.Path.V1 {
    public struct Channels: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var channels: Knock.Path.V1.Channels { .init(contract: contract) }
}
