public import Knock_Management_Contracts_2
public import Knock_Management_Types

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

    public func create(
        _ query: KnockManagementContracts2.V1.Webhooks.Request.CreateQuery,
        _ request: KnockManagementContracts2.V1.Webhooks.Request.Create
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Webhooks.Reply.Create {
        try await self.contract.v1.webhooks.create(query, request)
    }
}
