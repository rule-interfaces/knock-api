public import Coder
public import IETF_RFC_9562
public import JSON
public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.Workflow {
    public struct Run: Sendable {
        package let contract: KnockManagementContracts.API
        package let workflowKey: String
    }
}

extension Knock.Management.Path.V1.Workflow {
    public var run: Knock.Management.Path.V1.Workflow.Run { .init(contract: contract, workflowKey: workflowKey) }
}

extension Knock.Management.Path.V1.Workflow.Run {
    public func callAsFunction(
        recipients: [KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction.Recipients],
        environment: String? = nil,
        branch: String? = nil,
        actor: KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction.Actor? = nil,
        cancellationKey: String? = nil,
        data: JSON? = nil,
        stepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        stepRef: String? = nil,
        tenant: String? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.RunWorkflowResponse {
        try await self.contract.v1.workflows.run(
            workflowKey: self.workflowKey,
            KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction(
                recipients: recipients,
                actor: actor,
                cancellationKey: cancellationKey,
                data: data,
                stepId: stepId,
                stepRef: stepRef,
                tenant: tenant
            )
        )
    }
}
