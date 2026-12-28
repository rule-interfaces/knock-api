public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Audience {
    public struct Discard: Sendable {
        package let contract: KnockManagementContracts.API
        package let audienceKey: String
    }
}

extension Knock.Management.Path.V1.Audience {
    public var discard: Knock.Management.Path.V1.Audience.Discard { .init(contract: contract, audienceKey: audienceKey) }
}

extension Knock.Management.Path.V1.Audience.Discard {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Audiences.Discard.Reply.CallAsFunction {
        try await self.contract.v1.audiences.discard(audienceKey: self.audienceKey, KnockManagementContracts2.V1.Audiences.Discard.RequestValues.CallAsFunctionQuery(environment: environment))
    }
}
