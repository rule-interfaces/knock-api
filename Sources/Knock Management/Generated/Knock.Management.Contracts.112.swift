public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.ReusableRequest {
    public struct Unarchive: Sendable {
        package let contract: KnockManagementContracts.API
        package let reusableRequestKey: String
    }
}

extension Knock.Management.Path.V1.ReusableRequest {
    public var unarchive: Knock.Management.Path.V1.ReusableRequest.Unarchive { .init(contract: contract, reusableRequestKey: reusableRequestKey) }
}

extension Knock.Management.Path.V1.ReusableRequest.Unarchive {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ReusableRequests.Unarchive.Reply.CallAsFunction {
        try await self.contract.v1.reusableRequests.unarchive(
            reusableRequestKey: self.reusableRequestKey,
            KnockManagementContracts2.V1.ReusableRequests.Unarchive.RequestValues.CallAsFunctionQuery(environment: environment)
        )
    }
}
