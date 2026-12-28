import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.HeadlessAccounts {
    public struct Challenge: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.HeadlessAccounts {
    public var challenge: Knock.Management.Path.V1.HeadlessAccounts.Challenge { .init(contract: contract) }
}

extension Knock.Management.Path.V1.HeadlessAccounts.Challenge {
    public func create() async throws(Knock.Management.Failure) -> Knock.Management.HeadlessAccountChallenge { try await self.contract.v1.headlessAccounts.challenge.create() }
}
