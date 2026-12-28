public import Knock_Types

extension Knock.Path.V1.Integrations {
    public struct Census: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Integrations {
    public var census: Knock.Path.V1.Integrations.Census { .init(contract: contract) }
}
