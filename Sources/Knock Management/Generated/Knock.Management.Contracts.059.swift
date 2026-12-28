public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Workflow {
    public struct Unarchive: Sendable {
        package let contract: KnockManagementContracts.API
        package let workflowKey: String
    }
}

extension Knock.Management.Path.V1.Workflow {
    public var unarchive: Knock.Management.Path.V1.Workflow.Unarchive { .init(contract: contract, workflowKey: workflowKey) }
}

extension Knock.Management.Path.V1.Workflow.Unarchive {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Unarchive.Reply.CallAsFunction {
        try await self.contract.v1.workflows.unarchive(workflowKey: self.workflowKey, KnockManagementContracts1.V1.Workflows.Unarchive.RequestValues.CallAsFunctionQuery(environment: environment))
    }
}
