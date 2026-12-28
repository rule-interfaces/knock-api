public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Workflow {
    public struct Discard: Sendable {
        package let contract: KnockManagementContracts.API
        package let workflowKey: String
    }
}

extension Knock.Management.Path.V1.Workflow {
    public var discard: Knock.Management.Path.V1.Workflow.Discard { .init(contract: contract, workflowKey: workflowKey) }
}

extension Knock.Management.Path.V1.Workflow.Discard {
    public func callAsFunction(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Discard.Reply.CallAsFunction {
        try await self.contract.v1.workflows.discard(
            workflowKey: self.workflowKey,
            KnockManagementContracts1.V1.Workflows.Discard.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch)
        )
    }
}
