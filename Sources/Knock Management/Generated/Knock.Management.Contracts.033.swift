public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct ReusableRequests: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var reusableRequests: Knock.Management.Path.V1.ReusableRequests { .init(contract: contract) }
}

extension Knock.Management.Path.V1.ReusableRequests {
    public func list(
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ReusableRequests.Reply.List {
        try await self.contract.v1.reusableRequests.list(
            KnockManagementContracts2.V1.ReusableRequests.Request.ListQuery(
                environment: environment,
                branch: branch,
                annotate: annotate,
                hideUncommittedChanges: hideUncommittedChanges,
                after: after,
                before: before,
                limit: limit
            )
        )
    }
}
