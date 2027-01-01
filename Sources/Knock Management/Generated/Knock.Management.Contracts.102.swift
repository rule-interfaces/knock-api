public import Knock_Management_Contracts_2

extension Knock.Management.Path.V1.Audience {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let audienceKey: String
    }
}

extension Knock.Management.Path.V1.Audience {
    public var validate: Knock.Management.Path.V1.Audience.Validate { .init(contract: contract, audienceKey: audienceKey) }
}

extension Knock.Management.Path.V1.Audience.Validate {
    public func callAsFunction(
        audience: Knock.Management.AudienceRequest,
        environment: String? = nil,
        branch: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Audiences.Validate.Reply.CallAsFunction {
        try await self.contract.v1.audiences.validate(
            audienceKey: self.audienceKey,
            KnockManagementContracts2.V1.Audiences.Validate.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts2.V1.Audiences.Validate.RequestValues.CallAsFunction(audience: audience)
        )
    }
}
