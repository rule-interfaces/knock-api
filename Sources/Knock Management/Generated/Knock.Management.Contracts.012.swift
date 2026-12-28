public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Partials {
    public struct Preview: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.Partials {
    public var preview: Knock.Management.Path.V1.Partials.Preview { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Partials.Preview {
    public func callAsFunction(
        _ query: KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> Knock.Management.PreviewPartialResponse {
        try await self.contract.v1.partials.preview(query, request)
    }
}
