public import Coder
public import IETF_RFC_3339
public import Knock_Types

extension Knock.Path.V1 {
    public struct WorkflowRecipientRuns: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var workflowRecipientRuns: Knock.Path.V1.WorkflowRecipientRuns { .init(contract: contract) }
}

extension Knock.Path.V1.WorkflowRecipientRuns {
    public func list(
        after: String? = nil,
        before: String? = nil,
        pageSize: Int64? = nil,
        workflow: String? = nil,
        status: [KnockContracts.API.V1.WorkflowRecipientRuns.Request.ListQuery.Status]? = nil,
        tenant: String? = nil,
        hasErrors: Bool? = nil,
        recipient: Knock.RecipientReferenceForm? = nil,
        startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Knock.Failure) -> Knock.ListWorkflowRecipientRunsResponse {
        try await self.contract.v1.workflowRecipientRuns.list(
            KnockContracts.API.V1.WorkflowRecipientRuns.Request.ListQuery(
                after: after,
                before: before,
                pageSize: pageSize,
                workflow: workflow,
                status: status,
                tenant: tenant,
                hasErrors: hasErrors,
                recipient: recipient,
                startingAt: startingAt,
                endingAt: endingAt
            )
        )
    }
}
