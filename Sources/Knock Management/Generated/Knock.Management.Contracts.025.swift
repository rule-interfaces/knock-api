public import JSON
public import Knock_Management_Contracts_1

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
        channelType: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.ChannelType,
        recipient: Knock.Management.RecipientReference,
        template: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Template,
        environment: String? = nil,
        branch: String? = nil,
        actor: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Actor? = nil,
        data: JSON? = nil,
        layout: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Layout? = nil,
        tenant: String? = nil,
        workflow: KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction.Workflow? = nil
    ) async throws(Knock.Management.Failure) -> Knock.Management.PreviewTemplateResponse {
        try await self.contract.v1.templates.preview(
            KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunctionQuery(environment: environment, branch: branch),
            KnockManagementContracts1.V1.Templates.Preview.RequestValues.CallAsFunction(
                channelType: channelType,
                recipient: recipient,
                template: template,
                actor: actor,
                data: data,
                layout: layout,
                tenant: tenant,
                workflow: workflow
            )
        )
    }
}
