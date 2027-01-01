public import Coder
public import Email
import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.HeadlessAccounts {
    public struct Claim: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.HeadlessAccounts {
    public var claim: Knock.Management.Path.V1.HeadlessAccounts.Claim { .init(contract: contract) }
}

extension Knock.Management.Path.V1.HeadlessAccounts.Claim {
    public func callAsFunction(email: Coder::Coder.Text<Email::Email.Address>) async throws(Knock.Management.Failure) -> Knock.Management.HeadlessAccountClaim {
        try await self.contract.v1.headlessAccounts.claim(KnockManagementContracts2.V1.HeadlessAccounts.Claim.RequestValues.CallAsFunction(email: email))
    }
}
