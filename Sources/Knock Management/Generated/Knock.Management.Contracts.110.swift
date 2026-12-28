public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.ReusableRequest {
    public struct Discard: Sendable {
        package let contract: KnockManagementContracts.API
        package let reusableRequestKey: String
    }
}

extension Knock.Management.Path.V1.ReusableRequest {
    public var discard: Knock.Management.Path.V1.ReusableRequest.Discard { .init(contract: contract, reusableRequestKey: reusableRequestKey) }
}

extension Knock.Management.Path.V1.ReusableRequest.Discard {
    public func callAsFunction(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ReusableRequests.Discard.Reply.CallAsFunction {
        try await self.contract.v1.reusableRequests.discard(
            reusableRequestKey: self.reusableRequestKey,
            KnockManagementContracts2.V1.ReusableRequests.Discard.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch)
        )
    }
}
