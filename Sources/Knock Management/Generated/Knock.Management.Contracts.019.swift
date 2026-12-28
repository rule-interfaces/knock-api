public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Environments: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var environments: Knock.Management.Path.V1.Environments { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Environments {
    public func list(after: String? = nil, before: String? = nil, limit: Int64? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Environments.Reply.List {
        try await self.contract.v1.environments.list(KnockManagementContracts1.V1.Environments.Request.ListQuery(after: after, before: before, limit: limit))
    }

    public func create(name: String, hidePiiData: Bool? = nil, labelColor: String? = nil, precedingEnvironment: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.Environment {
        try await self.contract.v1.environments.create(
            KnockManagementContracts1.V1.Environments.Request.Create(name: name, hidePiiData: hidePiiData, labelColor: labelColor, precedingEnvironment: precedingEnvironment)
        )
    }
}
