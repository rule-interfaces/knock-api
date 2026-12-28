public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Audience {
    public struct Unarchive: Sendable {
        package let contract: KnockManagementContracts.API
        package let audienceKey: String
    }
}

extension Knock.Management.Path.V1.Audience {
    public var unarchive: Knock.Management.Path.V1.Audience.Unarchive { .init(contract: contract, audienceKey: audienceKey) }
}

extension Knock.Management.Path.V1.Audience.Unarchive {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Audiences.Unarchive.Reply.CallAsFunction {
        try await self.contract.v1.audiences.unarchive(audienceKey: self.audienceKey, KnockManagementContracts2.V1.Audiences.Unarchive.RequestValues.CallAsFunctionQuery(environment: environment))
    }
}
