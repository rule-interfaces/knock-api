public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Broadcasts: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var broadcasts: Knock.Management.Path.V1.Broadcasts { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Broadcasts {
    public func list(
        environment: String? = nil,
        branch: String? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Broadcasts.Reply.List {
        try await self.contract.v1.broadcasts.list(
            KnockManagementContracts1.V1.Broadcasts.Request.ListQuery(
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
