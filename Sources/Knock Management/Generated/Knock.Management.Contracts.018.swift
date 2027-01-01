public import JSON
public import Knock_Management_Contracts_1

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
        emailLayout: Knock.Management.EmailLayoutRequest,
        recipient: Knock.Management.RecipientReference,
        environment: String? = nil,
        branch: String? = nil,
        actor: KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction.Actor? = nil,
        data: JSON? = nil,
        tenant: String? = nil,
        workflow: KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction.Workflow? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.PreviewEmailLayoutResponse {
        try await self.contract.v1.emailLayouts.preview(
            KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction(emailLayout: emailLayout, recipient: recipient, actor: actor, data: data, tenant: tenant, workflow: workflow)
        )
    }
}
