public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.EmailLayout {
    public struct Discard: Sendable {
        package let contract: KnockManagementContracts.API
        package let emailLayoutKey: String
    }
}

extension Knock.Management.Path.V1.EmailLayout {
    public var discard: Knock.Management.Path.V1.EmailLayout.Discard { .init(contract: contract, emailLayoutKey: emailLayoutKey) }
}

extension Knock.Management.Path.V1.EmailLayout.Discard {
    public func callAsFunction(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.EmailLayouts.Discard.Reply.CallAsFunction {
        try await self.contract.v1.emailLayouts.discard(
            emailLayoutKey: self.emailLayoutKey,
            KnockManagementContracts1.V1.EmailLayouts.Discard.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch)
        )
    }
}
