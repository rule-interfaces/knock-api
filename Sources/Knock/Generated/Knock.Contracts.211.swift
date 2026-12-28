public import Knock_Types

extension Knock.Path.V1 {
    public struct WorkflowRecipientRun: Sendable {
        package let contract: KnockContracts.API
        package let id: String
    }
}

extension Knock.Path.V1 {
    public func workflowRecipientRun(_ id: String) -> Knock.Path.V1.WorkflowRecipientRun { .init(contract: contract, id: id) }
}

extension Knock.Path.V1.WorkflowRecipientRun {
    public func get() async throws(Knock.Failure) -> Knock.WorkflowRecipientRunDetail { try await self.contract.v1.workflowRecipientRuns.get(id: self.id) }
}
