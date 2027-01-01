public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1 {
    public struct Workflow: Sendable {
        package let contract: KnockManagementContracts.API
        package let workflowKey: String
    }
}

extension Knock.Management.Path.V1 {
    public func workflow(_ workflowKey: String) -> Knock.Management.Path.V1.Workflow { .init(contract: contract, workflowKey: workflowKey) }
}

extension Knock.Management.Path.V1.Workflow {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        hideUncommittedChanges: Bool? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.ShowWorkflowResponse {
        try await self.contract.v1.workflows.get(
            workflowKey: self.workflowKey,
            KnockManagementContracts1.V1.Workflows.Request.GetQuery(environment: environment, branch: branch, annotate: annotate, hideUncommittedChanges: hideUncommittedChanges)
        )
    }

    public func upsert(
        workflow: Knock.Management.WorkflowRequest,
        environment: String? = nil,
        branch: String? = nil,
        annotate: Bool? = nil,
        force: Bool? = nil,
        commit: Bool? = nil,
        commitMessage: String? = nil,
        allowEmpty: Bool? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Reply.Upsert {
        try await self.contract.v1.workflows.upsert(
            workflowKey: self.workflowKey,
            KnockManagementContracts1.V1.Workflows.Request.UpsertQuery(
                environment: environment,
                branch: branch,
                annotate: annotate,
                force: force,
                commit: commit,
                commitMessage: commitMessage,
                allowEmpty: allowEmpty
            ),
            KnockManagementContracts1.V1.Workflows.Request.Upsert(workflow: workflow)
        )
    }

    public func archive(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Workflows.Reply.Archive {
        try await self.contract.v1.workflows.archive(workflowKey: self.workflowKey, KnockManagementContracts1.V1.Workflows.Request.ArchiveQuery(environment: environment))
    }
}
