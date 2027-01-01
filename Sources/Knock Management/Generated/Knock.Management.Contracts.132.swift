import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Schema {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let itemType: String
    }
}

extension Knock.Management.Path.V1.Schema {
    public var validate: Knock.Management.Path.V1.Schema.Validate { .init(contract: contract, itemType: itemType) }
}

extension Knock.Management.Path.V1.Schema.Validate {
    public func callAsFunction(
        schema: Knock.Management.ItemSchemaRequest,
        collection: String? = nil,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.ValidateItemSchemaResponse {
        try await self.contract.v1.schemas.validate(
            itemType: self.itemType,
            KnockManagementContracts2.V1.Schemas.Validate.RequestValues.CallAsFunctionQuery(collection: collection, environment: environment, branch: branch),
            KnockManagementContracts2.V1.Schemas.Validate.RequestValues.CallAsFunction(schema: schema)
        )
    }
}
