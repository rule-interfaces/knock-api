public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.EmailLayout {
    public struct Default: Sendable {
        package let contract: KnockManagementContracts.API
        package let emailLayoutKey: String
    }
}

extension Knock.Management.Path.V1.EmailLayout {
    public var `default`: Knock.Management.Path.V1.EmailLayout.Default { .init(contract: contract, emailLayoutKey: emailLayoutKey) }
}

extension Knock.Management.Path.V1.EmailLayout.Default {
    public func set(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.EmailLayouts.Default.Reply.Set {
        try await self.contract.v1.emailLayouts.`default`.set(
            emailLayoutKey: self.emailLayoutKey,
            KnockManagementContracts1.V1.EmailLayouts.Default.Request.SetQuery(environment: environment, branch: branch)
        )
    }
}
