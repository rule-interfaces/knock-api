public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.PreferenceCenter {
    public struct Reset: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.PreferenceCenter {
    public var reset: Knock.Management.Path.V1.PreferenceCenter.Reset { .init(contract: contract) }
}

extension Knock.Management.Path.V1.PreferenceCenter.Reset {
    public func callAsFunction(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.PreferenceCenter.Reset.Reply.CallAsFunction {
        try await self.contract.v1.preferenceCenter.reset(KnockManagementContracts2.V1.PreferenceCenter.Reset.RequestValues.CallAsFunctionQuery(environment: environment))
    }
}
