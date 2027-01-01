public import Coder
public import IETF_RFC_9562
public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct Webhook: Sendable {
        package let contract: KnockManagementContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Knock.Management.Path.V1 {
    public func webhook(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Knock.Management.Path.V1.Webhook { .init(contract: contract, id: id) }
}

extension Knock.Management.Path.V1.Webhook {
    public func get(environment: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.Webhook {
        try await self.contract.v1.webhooks.get(id: self.id, KnockManagementContracts2.V1.Webhooks.Request.GetQuery(environment: environment))
    }

    public func update(webhook: Knock.Management.WebhookRequest, environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Webhooks.Reply.Update {
        try await self.contract.v1.webhooks.update(
            id: self.id,
            KnockManagementContracts2.V1.Webhooks.Request.UpdateQuery(environment: environment),
            KnockManagementContracts2.V1.Webhooks.Request.Update(webhook: webhook)
        )
    }

    public func archive(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Webhooks.Reply.Archive {
        try await self.contract.v1.webhooks.archive(id: self.id, KnockManagementContracts2.V1.Webhooks.Request.ArchiveQuery(environment: environment))
    }
}
