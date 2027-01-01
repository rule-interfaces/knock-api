import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.HeadlessAccounts {
    public struct Status: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.HeadlessAccounts {
    public var status: Knock.Management.Path.V1.HeadlessAccounts.Status { .init(contract: contract) }
}

extension Knock.Management.Path.V1.HeadlessAccounts.Status {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.HeadlessAccountStatus { try await self.contract.v1.headlessAccounts.status.get() }
}
