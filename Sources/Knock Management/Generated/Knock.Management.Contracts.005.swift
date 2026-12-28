public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Variables: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var variables: Knock.Management.Path.V1.Variables { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Variables {
    public func list(
        environment: String? = nil,
        branch: String? = nil,
        type: KnockManagementContracts1.V1.Variables.Request.ListQuery.TypeValue? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Variables.Reply.List {
        try await self.contract.v1.variables.list(
            KnockManagementContracts1.V1.Variables.Request.ListQuery(environment: environment, branch: branch, type: type, after: after, before: before, limit: limit)
        )
    }
}
