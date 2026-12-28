public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Guide {
    public struct Discard: Sendable {
        package let contract: KnockManagementContracts.API
        package let guideKey: String
    }
}

extension Knock.Management.Path.V1.Guide {
    public var discard: Knock.Management.Path.V1.Guide.Discard { .init(contract: contract, guideKey: guideKey) }
}

extension Knock.Management.Path.V1.Guide.Discard {
    public func callAsFunction(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Guides.Discard.Reply.CallAsFunction {
        try await self.contract.v1.guides.discard(guideKey: self.guideKey, KnockManagementContracts2.V1.Guides.Discard.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch))
    }
}
