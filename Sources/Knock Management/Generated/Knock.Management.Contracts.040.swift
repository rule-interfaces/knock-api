public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct ApiKeys: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var apiKeys: Knock.Management.Path.V1.ApiKeys { .init(contract: contract) }
}

extension Knock.Management.Path.V1.ApiKeys {
    public func get(
        environment: String? = nil,
        type: KnockManagementContracts2.V1.ApiKeys.Request.GetQuery.TypeValue? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ApiKeys.Reply.Get {
        try await self.contract.v1.apiKeys.get(KnockManagementContracts2.V1.ApiKeys.Request.GetQuery(environment: environment, type: type, after: after, before: before, limit: limit))
    }

    public func create(
        name: String,
        type: KnockManagementContracts2.V1.ApiKeys.Request.Create.TypeValue,
        environment: String? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.ApiKey {
        try await self.contract.v1.apiKeys.create(
            KnockManagementContracts2.V1.ApiKeys.Request.CreateQuery(environment: environment),
            KnockManagementContracts2.V1.ApiKeys.Request.Create(name: name, type: type)
        )
    }
}
