public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1 {
    public struct Schema: Sendable {
        package let contract: KnockManagementContracts.API
        package let itemType: String
    }
}

extension Knock.Management.Path.V1 {
    public func schema(_ itemType: String) -> Knock.Management.Path.V1.Schema { .init(contract: contract, itemType: itemType) }
}

extension Knock.Management.Path.V1.Schema {
    public func get(collection: String? = nil, environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Schemas.Reply.Get {
        try await self.contract.v1.schemas.get(itemType: self.itemType, KnockManagementContracts2.V1.Schemas.Request.GetQuery(collection: collection, environment: environment, branch: branch))
    }

    public func upsert(
        schema: Knock.Management.ItemSchemaRequest,
        collection: String? = nil,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Schemas.Reply.Upsert {
        try await self.contract.v1.schemas.upsert(
            itemType: self.itemType,
            KnockManagementContracts2.V1.Schemas.Request.UpsertQuery(collection: collection, environment: environment, branch: branch),
            KnockManagementContracts2.V1.Schemas.Request.Upsert(schema: schema)
        )
    }
}
