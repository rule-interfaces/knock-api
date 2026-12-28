public import Knock_Management_Contracts_2
public import Knock_Management_Types

extension Knock.Management.Path.V1.Templates {
    public struct Preview: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1.Templates {
    public var preview: Knock.Management.Path.V1.Templates.Preview { .init(contract: contract) }
}

extension Knock.Management.Path.V1.Templates.Preview {
    public func callAsFunction(
        _ query: KnockManagementContracts2.V1.Templates.Preview.RequestValues.CallAsFunctionQuery,
        _ request: KnockManagementContracts2.V1.Templates.Preview.RequestValues.CallAsFunction
    ) async throws(Knock.Management.Failure) -> Knock.Management.PreviewTemplateResponse {
        try await self.contract.v1.templates.preview(query, request)
    }
}
