import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Billing {
    public struct Summary: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.Billing {
    public var summary: Knock.Management.Path.V1.Billing.Summary { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Billing.Summary {
    public func get() async throws(Knock.Management.Failure) -> Knock.Management.BillingSummary { try await self.contract.v1.billing.summary.get() }
}
