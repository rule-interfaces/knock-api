public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.EmailLayout {
    public struct Unarchive: Sendable {
        package let contract: KnockManagementContracts.API
        package let emailLayoutKey: String
    }
}

extension Knock.Management.Path.V1.EmailLayout {
    public var unarchive: Knock.Management.Path.V1.EmailLayout.Unarchive { .init(contract: contract, emailLayoutKey: emailLayoutKey) }
}

extension Knock.Management.Path.V1.EmailLayout.Unarchive {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.EmailLayouts.Unarchive.Reply.CallAsFunction {
        try await self.contract.v1.emailLayouts.unarchive(
            emailLayoutKey: self.emailLayoutKey,
            KnockManagementContracts1.V1.EmailLayouts.Unarchive.RequestValues.CallAsFunctionQuery(environment: environment)
        )
    }
}
