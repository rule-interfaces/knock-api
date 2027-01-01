public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Analytics: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var analytics: Knock.Management.Path.V1.Analytics { .init(contract: contract) }
}
