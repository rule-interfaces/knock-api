public import Knock_Types

extension Knock.Path.V1.Integrations {
    public struct Hightouch: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Integrations {
    public var hightouch: Knock.Path.V1.Integrations.Hightouch { .init(contract: contract) }
}
