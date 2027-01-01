public import JSON
public import Knock_Types

extension Knock.Path.V1 {
    public struct Notify: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1 {
    public var notify: Knock.Path.V1.Notify { .init(contract: contract) }
}

extension Knock.Path.V1.Notify {
    public func create(
        actor: Knock.RecipientReference,
        name: String,
        recipients: [Knock.RecipientReference],
        cancellationKey: String? = nil,
        data: JSON? = nil,
        idempotencyKey: String? = nil
    ) async throws(Knock.Failure) -> Knock.NotifyResponse {
        try await self.contract.v1.notify.create(
            KnockContracts.API.V1.Notify.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            KnockContracts.API.V1.Notify.Request.Create(actor: actor, name: name, recipients: recipients, cancellationKey: cancellationKey, data: data)
        )
    }
}
