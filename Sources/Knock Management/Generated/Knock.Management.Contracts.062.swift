public import Knock_Management_Contracts_1
public import Knock_Management_Types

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
        _ query: KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> Knock.Management.RunWorkflowResponse {
        try await self.contract.v1.workflows.run(workflowKey: self.workflowKey, query, request)
    }
}
