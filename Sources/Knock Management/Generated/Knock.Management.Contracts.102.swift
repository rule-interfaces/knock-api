public import Knock_Management_Contracts_2
public import Knock_Management_Types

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
        _ query: KnockManagementContracts2.V1.Audiences.Validate.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts2.V1.Audiences.Validate.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Audiences.Validate.Reply.CallAsFunction {
        try await self.contract.v1.audiences.validate(audienceKey: self.audienceKey, query, request)
    }
}
