public import Knock_Management_Types

extension Knock.Management.Path {
    public struct V1: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path {
    public var v1: Knock.Management.Path.V1 { .init(contract: contract) }
}
