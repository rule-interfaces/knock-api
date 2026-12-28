public import Knock_Types

extension Knock.Path.V1 {
    public struct Workflow: Sendable {
        package let contract: KnockContracts.API
        package let key: String
    }
}

extension Knock.Path.V1 {
    public func workflow(_ key: String) -> Knock.Path.V1.Workflow { .init(contract: contract, key: key) }
}

extension Knock.Path.V1.Workflow {
    public func cancel(cancellationKey: String, recipients: [Knock.RecipientReference]? = nil) async throws(Knock.Failure) {
        try await self.contract.v1.workflows.cancel(key: self.key, KnockContracts.API.V1.Workflows.Request.Cancel(cancellationKey: cancellationKey, recipients: recipients))
    }

    public func trigger(
        _ headers: KnockContracts.API.V1.Workflows.Request.TriggerHeaders,
        _ request: KnockContracts.API.V1.Workflows.Request.Trigger
    ) async throws(Knock.Failure) -> Knock.TriggerWorkflowResponse {
        try await self.contract.v1.workflows.trigger(key: self.key, headers, request)
    }
}
