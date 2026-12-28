public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Partials: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var partials: Knock.Management.Path.V1.Partials { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Partials {
    public func list(
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Partials.Reply.List {
        try await self.contract.v1.partials.list(
            KnockManagementContracts1.V1.Partials.Request.ListQuery(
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
