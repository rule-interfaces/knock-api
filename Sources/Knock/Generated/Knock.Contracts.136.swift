public import Knock_Types

extension Knock.Path.V1.Notify {
    public struct Cancel: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Notify {
    public var cancel: Knock.Path.V1.Notify.Cancel { .init(contract: contract) }
}

extension Knock.Path.V1.Notify.Cancel {
    public func callAsFunction(cancellationKey: String, name: String, recipients: [Knock.RecipientReference]? = nil) async throws(Knock.Failure) {
        try await self.contract.v1.notify.cancel(KnockContracts.API.V1.Notify.Cancel.RequestValues.CallAsFunction(cancellationKey: cancellationKey, name: name, recipients: recipients))
    }
}
