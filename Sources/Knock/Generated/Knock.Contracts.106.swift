public import JSON
public import Knock_Types

extension Knock.Path.V1.Integrations.Hightouch {
    public struct EmbeddedDestination: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Integrations.Hightouch {
    public var embeddedDestination: Knock.Path.V1.Integrations.Hightouch.EmbeddedDestination { .init(contract: contract) }
}

extension Knock.Path.V1.Integrations.Hightouch.EmbeddedDestination {
    public func create(id: String, jsonrpc: String, method: String, params: JSON? = nil) async throws(Knock.Failure) -> KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Reply.Create {
        try await self.contract.v1.integrations.hightouch.embeddedDestination.create(
            KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Request.Create(id: id, jsonrpc: jsonrpc, method: method, params: params)
        )
    }
}
