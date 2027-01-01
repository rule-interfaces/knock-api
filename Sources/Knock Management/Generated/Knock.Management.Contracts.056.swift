public import Knock_Management_Contracts_1

extension Knock.Management.Path.V1.Goal {
    public struct Attachment: Sendable {
        package let contract: KnockManagementContracts.API
        package let goalKey: String
        package let resourceType: String
        package let resourceKey: String
    }
}

extension Knock.Management.Path.V1.Goal {
    public func attachment(_ resourceType: String, _ resourceKey: String) -> Knock.Management.Path.V1.Goal.Attachment {
        .init(contract: contract, goalKey: goalKey, resourceType: resourceType, resourceKey: resourceKey)
    }
}

extension Knock.Management.Path.V1.Goal.Attachment {
    public func attach(
        attachment: Knock.Management.GoalAttachmentRequest,
        environment: String? = nil
    ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Attachments.Reply.Attach {
        try await self.contract.v1.goals.attachments.attach(
            goalKey: self.goalKey,
            resourceType: self.resourceType,
            resourceKey: self.resourceKey,
            KnockManagementContracts1.V1.Goals.Attachments.Request.AttachQuery(environment: environment),
            KnockManagementContracts1.V1.Goals.Attachments.Request.Attach(attachment: attachment)
        )
    }

    public func detach(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Attachments.Reply.Detach {
        try await self.contract.v1.goals.attachments.detach(
            goalKey: self.goalKey,
            resourceType: self.resourceType,
            resourceKey: self.resourceKey,
            KnockManagementContracts1.V1.Goals.Attachments.Request.DetachQuery(environment: environment)
        )
    }
}
