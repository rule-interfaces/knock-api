public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct HeadlessAccounts: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var headlessAccounts: Knock.Management.Path.V1.HeadlessAccounts { .init(contract: contract) }
}

extension Knock.Management.Path.V1.HeadlessAccounts {
    public func create(proofOfWork: KnockManagementContracts2.V1.HeadlessAccounts.Request.Create.ProofOfWork? = nil) async throws(Knock.Management.Failure) -> Knock.Management.HeadlessAccount {
        try await self.contract.v1.headlessAccounts.create(KnockManagementContracts2.V1.HeadlessAccounts.Request.Create(proofOfWork: proofOfWork))
    }
}
