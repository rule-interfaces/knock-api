public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct ApiKeys: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var apiKeys: Knock.Management.Path.V1.ApiKeys { .init(contract: contract) }
}
