public import Knock_Management_Contracts_1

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
        guide: Knock.Management.GuideRequest,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Guides.Validate.Reply.CallAsFunction {
        try await self.contract.v1.guides.validate(
            guideKey: self.guideKey,
            KnockManagementContracts1.V1.Guides.Validate.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Guides.Validate.RequestValues.CallAsFunction(guide: guide)
        )
    }
}
