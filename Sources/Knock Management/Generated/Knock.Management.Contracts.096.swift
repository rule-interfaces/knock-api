public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Guide {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let guideKey: String
    }
}

extension Knock.Management.Path.V1.Guide {
    public var validate: Knock.Management.Path.V1.Guide.Validate { .init(contract: contract, guideKey: guideKey) }
}

extension Knock.Management.Path.V1.Guide.Validate {
    public func callAsFunction(
        _ query: KnockManagementContracts2.V1.Guides.Validate.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts2.V1.Guides.Validate.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Guides.Validate.Reply.CallAsFunction {
        try await self.contract.v1.guides.validate(guideKey: self.guideKey, query, request)
    }
}
