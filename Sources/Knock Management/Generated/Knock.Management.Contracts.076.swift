public import Knock_Management_Contracts_1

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
        status: Bool,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Activate.Reply.CallAsFunction {
        try await self.contract.v1.workflows.activate(
            workflowKey: self.workflowKey,
            KnockManagementContracts1.V1.Workflows.Activate.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Workflows.Activate.RequestValues.CallAsFunction(status: status)
        )
    }
}
