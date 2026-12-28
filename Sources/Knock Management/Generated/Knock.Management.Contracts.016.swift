public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct EmailLayouts: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var emailLayouts: Knock.Management.Path.V1.EmailLayouts { .init(contract: contract) }
}

extension Knock.Management.Path.V1.EmailLayouts {
    public func list(
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.EmailLayouts.Reply.List {
        try await self.contract.v1.emailLayouts.list(
            KnockManagementContracts1.V1.EmailLayouts.Request.ListQuery(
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
