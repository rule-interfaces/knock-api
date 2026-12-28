public import JSON
public import Knock_Types

extension Knock.Path.V1.Integrations.Census {
    public struct CustomDestination: Sendable {
        package let contract: KnockContracts.API
    }
}

extension Knock.Path.V1.Integrations.Census {
    public var customDestination: Knock.Path.V1.Integrations.Census.CustomDestination { .init(contract: contract) }
}

extension Knock.Path.V1.Integrations.Census.CustomDestination {
    public func create(id: String, jsonrpc: String, method: String, params: JSON? = nil) async throws(Knock.Failure) -> KnockContracts.API.V1.Integrations.Census.CustomDestination.Reply.Create {
        try await self.contract.v1.integrations.census.customDestination.create(
            KnockContracts.API.V1.Integrations.Census.CustomDestination.Request.Create(id: id, jsonrpc: jsonrpc, method: method, params: params)
        )
    }
}
