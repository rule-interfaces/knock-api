public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Audiences: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var audiences: Knock.Management.Path.V1.Audiences { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Audiences {
    public func list(
        environment: String? = nil,
        branch: String? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Audiences.Reply.List {
        try await self.contract.v1.audiences.list(
            KnockManagementContracts2.V1.Audiences.Request.ListQuery(
                environment: environment,
                branch: branch,
                after: after,
                before: before,
                limit: limit,
                annotate: annotate,
                hideUncommittedChanges: hideUncommittedChanges
            )
        )
    }
}
