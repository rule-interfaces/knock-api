public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct Webhooks: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var webhooks: Knock.Management.Path.V1.Webhooks { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Webhooks {
    public func list(
        environment: String? = nil,
        eventType: String? = nil,
        active: Bool? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Webhooks.Reply.List {
        try await self.contract.v1.webhooks.list(
            KnockManagementContracts2.V1.Webhooks.Request.ListQuery(environment: environment, eventType: eventType, active: active, after: after, before: before, limit: limit)
        )
    }

    public func create(webhook: Knock.Management.WebhookRequest, environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Webhooks.Reply.Create {
        try await self.contract.v1.webhooks.create(
            KnockManagementContracts2.V1.Webhooks.Request.CreateQuery(environment: environment),
            KnockManagementContracts2.V1.Webhooks.Request.Create(webhook: webhook)
        )
    }
}
