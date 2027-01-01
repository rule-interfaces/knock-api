public import JSON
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
        recipients: [Knock.RecipientRequest],
        actor: KnockContracts.API.V1.Workflows.Request.Trigger.Actor? = nil,
        cancellationKey: String? = nil,
        data: JSON? = nil,
        settings: KnockContracts.API.V1.Workflows.Request.Trigger.Settings? = nil,
        tenant: KnockContracts.API.V1.Workflows.Request.Trigger.Tenant? = nil,
        idempotencyKey: String? = nil
    ) async throws(Knock.Failure) -> Knock.TriggerWorkflowResponse {
        try await self.contract.v1.workflows.trigger(
            key: self.key,
            KnockContracts.API.V1.Workflows.Request.TriggerHeaders(idempotencyKey: idempotencyKey),
            KnockContracts.API.V1.Workflows.Request.Trigger(recipients: recipients, actor: actor, cancellationKey: cancellationKey, data: data, settings: settings, tenant: tenant)
        )
    }
}
