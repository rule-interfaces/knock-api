public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct MessageTypes: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var messageTypes: Knock.Management.Path.V1.MessageTypes { .init(contract: contract) }
}

extension Knock.Management.Path.V1.MessageTypes {
    public func list(
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.MessageTypes.Reply.List {
        try await self.contract.v1.messageTypes.list(
            KnockManagementContracts1.V1.MessageTypes.Request.ListQuery(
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
