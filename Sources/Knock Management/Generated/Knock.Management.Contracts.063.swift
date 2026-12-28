public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Workflow {
    public struct Activate: Sendable {
        package let contract: KnockManagementContracts.API
        package let workflowKey: String
    }
}

extension Knock.Management.Path.V1.Workflow {
    public var activate: Knock.Management.Path.V1.Workflow.Activate { .init(contract: contract, workflowKey: workflowKey) }
}

extension Knock.Management.Path.V1.Workflow.Activate {
    public func callAsFunction(
        _ query: KnockManagementContracts1.V1.Workflows.Activate.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts1.V1.Workflows.Activate.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Activate.Reply.CallAsFunction {
        try await self.contract.v1.workflows.activate(workflowKey: self.workflowKey, query, request)
    }
}
