public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Guide {
    public struct Unarchive: Sendable {
        package let contract: KnockManagementContracts.API
        package let guideKey: String
    }
}

extension Knock.Management.Path.V1.Guide {
    public var unarchive: Knock.Management.Path.V1.Guide.Unarchive { .init(contract: contract, guideKey: guideKey) }
}

extension Knock.Management.Path.V1.Guide.Unarchive {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Guides.Unarchive.Reply.CallAsFunction {
        try await self.contract.v1.guides.unarchive(guideKey: self.guideKey, KnockManagementContracts2.V1.Guides.Unarchive.RequestValues.CallAsFunctionQuery(environment: environment))
    }
}
