public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Schemas: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var schemas: Knock.Management.Path.V1.Schemas { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Schemas {
    public func list(itemType: String? = nil, environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Schemas.Reply.List {
        try await self.contract.v1.schemas.list(KnockManagementContracts2.V1.Schemas.Request.ListQuery(itemType: itemType, environment: environment, branch: branch))
    }
}
