public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Guide {
    public struct Activate: Sendable {
        package let contract: KnockManagementContracts.API
        package let guideKey: String
    }
}

extension Knock.Management.Path.V1.Guide {
    public var activate: Knock.Management.Path.V1.Guide.Activate { .init(contract: contract, guideKey: guideKey) }
}

extension Knock.Management.Path.V1.Guide.Activate {
    public func callAsFunction(
        _ query: KnockManagementContracts2.V1.Guides.Activate.RequestValues.CallAsFunctionQuery,
        _ request: Knock.Management.GuideActivationParams
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Guides.Activate.Reply.CallAsFunction {
        try await self.contract.v1.guides.activate(guideKey: self.guideKey, query, request)
    }
}
