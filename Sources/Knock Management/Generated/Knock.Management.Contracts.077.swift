public import Coder
public import IETF_RFC_3339
public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.Workflow {
    public struct Analytics: Sendable {
        package let contract: KnockManagementContracts.API
        package let workflowKey: String
    }
}

extension Knock.Management.Path.V1.Workflow {
    public var analytics: Knock.Management.Path.V1.Workflow.Analytics { .init(contract: contract, workflowKey: workflowKey) }
}

extension Knock.Management.Path.V1.Workflow.Analytics {
    public func get(
        environment: String? = nil,
        branch: String? = nil,
        startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timezone: String? = nil,
        interval: KnockManagementContracts1.V1.Workflows.Analytics.Request.GetQuery.Interval? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.WorkflowAnalytics {
        try await self.contract.v1.workflows.analytics.get(
            workflowKey: self.workflowKey,
            KnockManagementContracts1.V1.Workflows.Analytics.Request.GetQuery(
                environment: environment,
                branch: branch,
                startingAt: startingAt,
                endingAt: endingAt,
                timezone: timezone,
                interval: interval
            )
        )
    }
}
