public import Knock_Management_Types

extension Knock.Management.Path.V1.Workflow {
    public struct Steps: Sendable {
        package let contract: KnockManagementContracts.API
        package let workflowKey: String
    }
}

extension Knock.Management.Path.V1.Workflow {
    public var steps: Knock.Management.Path.V1.Workflow.Steps { .init(contract: contract, workflowKey: workflowKey) }
}
