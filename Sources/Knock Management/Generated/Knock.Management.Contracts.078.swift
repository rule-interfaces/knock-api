public import JSON
public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.Workflow {
    public struct Step: Sendable {
        package let contract: KnockManagementContracts.API
        package let workflowKey: String
        package let stepRef: String
    }
}

extension Knock.Management.Path.V1.Workflow {
    public func step(_ stepRef: String) -> Knock.Management.Path.V1.Workflow.Step { .init(contract: contract, workflowKey: workflowKey, stepRef: stepRef) }
}

extension Knock.Management.Path.V1.Workflow.Step {
    public func previewTemplate(
        recipient: Knock.Management.RecipientReference,
        environment: String? = nil,
        branch: String? = nil,
        actor: KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplate.Actor? = nil,
        data: JSON? = nil,
        tenant: String? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.PreviewWorkflowTemplateResponse {
        try await self.contract.v1.workflows.steps.previewTemplate(
            workflowKey: self.workflowKey,
            stepRef: self.stepRef,
            KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplateQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplate(recipient: recipient, actor: actor, data: data, tenant: tenant)
        )
    }
}
