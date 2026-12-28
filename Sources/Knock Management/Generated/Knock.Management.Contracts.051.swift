public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.ApiKeys {
    public struct Exchange: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.ApiKeys {
    public var exchange: Knock.Management.Path.V1.ApiKeys.Exchange { .init(contract: contract) }
}

extension Knock.Management.Path.V1.ApiKeys.Exchange {
    public func callAsFunction(
        environment: String? = nil,
        type: KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues.CallAsFunctionQuery.TypeValue? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.ApiKeys.Exchange.Reply.CallAsFunction {
        try await self.contract.v1.apiKeys.exchange(KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues.CallAsFunctionQuery(environment: environment, type: type))
    }
}
