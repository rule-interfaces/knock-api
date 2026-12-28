public import Knock_Types

extension Knock.Path.V1.Schedules {
    public struct Bulk: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Schedules {
    public var bulk: Knock.Path.V1.Schedules.Bulk { .init(contract: contract) }
}
