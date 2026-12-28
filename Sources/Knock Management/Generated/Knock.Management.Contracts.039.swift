public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Members: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var members: Knock.Management.Path.V1.Members { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Members {
    public func list(
        role: String? = nil,
        email: String? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Members.Reply.List {
        try await self.contract.v1.members.list(KnockManagementContracts2.V1.Members.Request.ListQuery(role: role, email: email, after: after, before: before, limit: limit))
    }
}
