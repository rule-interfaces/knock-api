public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1.Goal {
    public struct Attachments: Sendable {
        package let contract: KnockManagementContracts.API
        package let goalKey: String
    }
}

extension Knock.Management.Path.V1.Goal {
    public var attachments: Knock.Management.Path.V1.Goal.Attachments { .init(contract: contract, goalKey: goalKey) }
}

extension Knock.Management.Path.V1.Goal.Attachments {
    public func list(environment: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Goals.Attachments.Reply.List {
        try await self.contract.v1.goals.attachments.list(goalKey: self.goalKey, KnockManagementContracts1.V1.Goals.Attachments.Request.ListQuery(environment: environment))
    }
}
