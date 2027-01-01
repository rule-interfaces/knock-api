public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.Workflow {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let workflowKey: String
    }
}

extension Knock.Management.Path.V1.Workflow {
    public var validate: Knock.Management.Path.V1.Workflow.Validate { .init(contract: contract, workflowKey: workflowKey) }
}

extension Knock.Management.Path.V1.Workflow.Validate {
    public func callAsFunction(
        workflow: Knock.Management.WorkflowRequest,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Validate.Reply.CallAsFunction {
        try await self.contract.v1.workflows.validate(
            workflowKey: self.workflowKey,
            KnockManagementContracts1.V1.Workflows.Validate.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Workflows.Validate.RequestValues.CallAsFunction(workflow: workflow)
        )
    }
}
