public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Templates: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var templates: Knock.Management.Path.V1.Templates { .init(contract: contract) }
}
