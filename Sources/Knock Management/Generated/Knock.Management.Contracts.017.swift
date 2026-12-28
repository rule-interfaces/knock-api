public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.EmailLayouts {
    public struct Preview: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.EmailLayouts {
    public var preview: Knock.Management.Path.V1.EmailLayouts.Preview { .init(contract: contract) }
}

extension Knock.Management.Path.V1.EmailLayouts.Preview {
    public func callAsFunction(
        _ query: KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> Knock.Management.PreviewEmailLayoutResponse {
        try await self.contract.v1.emailLayouts.preview(query, request)
    }
}
