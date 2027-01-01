public import JSON
public import Knock_Management_Contracts_1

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
        partial: Knock.Management.PartialRequest,
        environment: String? = nil,
        branch: String? = nil,
        data: JSON? = nil,
        layout: KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunction.Layout? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.PreviewPartialResponse {
        try await self.contract.v1.partials.preview(
            KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunction(partial: partial, data: data, layout: layout)
        )
    }
}
