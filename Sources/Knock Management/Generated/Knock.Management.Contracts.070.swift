import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Source {
    public struct Events: Sendable {
        package let contract: KnockManagementContracts.API
        package let key: String
    }
}

extension Knock.Management.Path.V1.Source {
    public var events: Knock.Management.Path.V1.Source.Events { .init(contract: contract, key: key) }
}

extension Knock.Management.Path.V1.Source.Events {
    public func list(environment: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.SourceEventsResponse {
        try await self.contract.v1.sources.events.list(key: self.key, KnockManagementContracts1.V1.Sources.Events.Request.ListQuery(environment: environment))
    }
}
