public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct Guides: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var guides: Knock.Management.Path.V1.Guides { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Guides {
    public func list(
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil,
        includeJsonSchema: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Guides.Reply.List {
        try await self.contract.v1.guides.list(
            KnockManagementContracts2.V1.Guides.Request.ListQuery(
                environment: environment,
                branch: branch,
                annotate: annotate,
                hideUncommittedChanges: hideUncommittedChanges,
                after: after,
                before: before,
                limit: limit,
                includeJsonSchema: includeJsonSchema
            )
        )
    }
}
