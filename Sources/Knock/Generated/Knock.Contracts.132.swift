public import Knock_Types

extension Knock.Path.V1.Tenants {
    public struct Bulk: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Tenants {
    public var bulk: Knock.Path.V1.Tenants.Bulk { .init(contract: contract) }
}
