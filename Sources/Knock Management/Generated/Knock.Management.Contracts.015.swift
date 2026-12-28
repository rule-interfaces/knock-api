public import Knock_Management_Contracts_1
public import Knock_Management_Types

extension Knock.Management.Path.V1 {
    public struct GuideGroups: Sendable {
        package let contract: KnockManagementContracts.API
    }
}

extension Knock.Management.Path.V1 {
    public var guideGroups: Knock.Management.Path.V1.GuideGroups { .init(contract: contract) }
}

extension Knock.Management.Path.V1.GuideGroups {
    public func list(environment: String? = nil, branch: String? = nil) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.GuideGroups.Reply.List {
        try await self.contract.v1.guideGroups.list(KnockManagementContracts1.V1.GuideGroups.Request.ListQuery(environment: environment, branch: branch))
    }
}
