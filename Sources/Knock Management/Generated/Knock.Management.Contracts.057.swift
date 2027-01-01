public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct SigningKeys: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var signingKeys: Knock.Management.Path.V1.SigningKeys { .init(contract: contract) }
}

extension Knock.Management.Path.V1.SigningKeys {
    public func get(
        environment: String? = nil,
        after: String? = nil,
        before: String? = nil,
        limit: Int64? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.SigningKeys.Reply.Get {
        try await self.contract.v1.signingKeys.get(KnockManagementContracts2.V1.SigningKeys.Request.GetQuery(environment: environment, after: after, before: before, limit: limit))
    }

    public func create(environment: String, publicKey: String? = nil) async throws(Knock.Management.Failure) -> Knock.Management.SigningKey {
        try await self.contract.v1.signingKeys.create(
            KnockManagementContracts2.V1.SigningKeys.Request.CreateQuery(environment: environment),
            KnockManagementContracts2.V1.SigningKeys.Request.Create(publicKey: publicKey)
        )
    }
}
