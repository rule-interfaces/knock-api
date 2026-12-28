public import Knock_Management_Contracts_2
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
        _ query: KnockManagementContracts2.V1.Schemas.Validate.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts2.V1.Schemas.Validate.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> Knock.Management.ValidateItemSchemaResponse {
        try await self.contract.v1.schemas.validate(itemType: self.itemType, query, request)
    }
}
