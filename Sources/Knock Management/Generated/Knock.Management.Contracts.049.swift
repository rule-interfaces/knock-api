public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Billing: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var billing: Knock.Management.Path.V1.Billing { .init(contract: contract) }
}
