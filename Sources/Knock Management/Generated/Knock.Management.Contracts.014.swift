import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Whoami: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var whoami: Knock.Management.Path.V1.Whoami { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Whoami {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.WhoamiResponse { try await self.contract.v1.whoami.get() }
}
