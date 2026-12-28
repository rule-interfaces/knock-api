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
    public func create(_ headers: KnockContracts.API.V1.Notify.Request.CreateHeaders, _ request: KnockContracts.API.V1.Notify.Request.Create) async throws(Knock.Failure) -> Knock.NotifyResponse {
        try await self.contract.v1.notify.create(headers, request)
    }
}
