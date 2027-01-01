public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct Domains: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var domains: Knock.Management.Path.V1.Domains { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Domains {
    public func get(
        type: KnockManagementContracts2.V1.Domains.Request.GetQuery.TypeValue? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Domains.Reply.GetQuery {
        try await self.contract.v1.domains.get(KnockManagementContracts2.V1.Domains.Request.GetQuery(type: type, after: after, before: before, limit: limit))
    }
}
