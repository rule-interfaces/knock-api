public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Workflows: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var workflows: Knock.Management.Path.V1.Workflows { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Workflows {
    public func list(
        environment: String? = nil,
        branch: String? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Reply.List {
        try await self.contract.v1.workflows.list(
            KnockManagementContracts1.V1.Workflows.Request.ListQuery(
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
