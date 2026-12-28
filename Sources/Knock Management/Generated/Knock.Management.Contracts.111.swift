public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.ReusableRequest {
    public struct Validate: Sendable {
        package let contract: KnockManagementContracts.API
        package let reusableRequestKey: String
    }
}

extension Knock.Management.Path.V1.ReusableRequest {
    public var validate: Knock.Management.Path.V1.ReusableRequest.Validate { .init(contract: contract, reusableRequestKey: reusableRequestKey) }
}

extension Knock.Management.Path.V1.ReusableRequest.Validate {
    public func callAsFunction(
        _ query: KnockManagementContracts2.V1.ReusableRequests.Validate.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts2.V1.ReusableRequests.Validate.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ReusableRequests.Validate.Reply.CallAsFunction {
        try await self.contract.v1.reusableRequests.validate(reusableRequestKey: self.reusableRequestKey, query, request)
    }
}
