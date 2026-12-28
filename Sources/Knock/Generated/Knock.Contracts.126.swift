public import Knock_Types

extension Knock.Path.V1.Providers {
    public struct Slack: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Providers {
    public var slack: Knock.Path.V1.Providers.Slack { .init(contract: contract) }
}
